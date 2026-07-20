require 'cairo'

-- Safe load of cairo_xlib to prevent crashes if it is not compiled or available
local has_xlib, xlib = pcall(require, 'cairo_xlib')

-- Helper to parse hex colors to RGB decimals
local function hex_to_rgb(hex, alpha)
    local hex = hex:gsub("#","")
    local r = tonumber("0x"..hex:sub(1,2)) / 255
    local g = tonumber("0x"..hex:sub(3,4)) / 255
    local b = tonumber("0x"..hex:sub(5,6)) / 255
    return r, g, b, alpha or 1.0
end

-- Draw a single circular gauge
local function draw_ring(cr, x, y, radius, thickness, percent, bg_hex, fg_hex)
    local angle = (percent / 100) * 2 * math.pi
    
    -- Draw background ring (semi-transparent version of the color)
    local bg_r, bg_g, bg_b, bg_a = hex_to_rgb(bg_hex, 0.15)
    cairo_set_source_rgba(cr, bg_r, bg_g, bg_b, bg_a)
    cairo_set_line_width(cr, thickness)
    cairo_arc(cr, x, y, radius, 0, 2 * math.pi)
    cairo_stroke(cr)
    
    -- Draw foreground ring (active percentage)
    if percent > 0 then
        local fg_r, fg_g, fg_b, fg_a = hex_to_rgb(fg_hex, 1.0)
        cairo_set_source_rgba(cr, fg_r, fg_g, fg_b, fg_a)
        cairo_set_line_width(cr, thickness)
        cairo_set_line_cap(cr, 1) -- CAIRO_LINE_CAP_ROUND
        
        -- Draw arc starting from the top (-math.pi/2)
        cairo_arc(cr, x, y, radius, -math.pi/2, -math.pi/2 + angle)
        cairo_stroke(cr)
    end
end

-- Draw text centered inside the gauge
local function draw_centered_text(cr, x, y, text, font_name, font_size, color_hex, is_bold)
    local weight = 0 -- CAIRO_FONT_WEIGHT_NORMAL
    if is_bold then
        weight = 1 -- CAIRO_FONT_WEIGHT_BOLD
    end
    cairo_select_font_face(cr, font_name, 0, weight)
    cairo_set_font_size(cr, font_size)
    local r, g, b, a = hex_to_rgb(color_hex, 1.0)
    cairo_set_source_rgba(cr, r, g, b, a)
    
    -- Dynamic centering using pcall in case cairo_text_extents_t is not available
    local status, extents = pcall(function()
        local ext = cairo_text_extents_t:create()
        cairo_text_extents(cr, text, ext)
        return ext
    end)
    
    if status and extents then
        cairo_move_to(cr, x - (extents.width / 2) - extents.x_bearing, y - (extents.height / 2) - extents.y_bearing)
    else
        -- Fallback centering calculation
        local len = string.len(text)
        local est_width = len * (font_size * 0.55)
        if text:find("%%") then
            est_width = est_width + 2
        end
        cairo_move_to(cr, x - (est_width / 2), y + (font_size * 0.35))
    end
    cairo_show_text(cr, text)
end

-- Main draw hook function called by Conky
function conky_draw_gauges()
    if conky_window == nil then
        return
    end
    
    local cs = nil
    local is_modern = false
    
    -- Determine which surface creation method to use
    if conky_surface then
        cs = conky_surface()
        is_modern = true
    elseif has_xlib and cairo_xlib_surface_create then
        cs = cairo_xlib_surface_create(conky_window.display,
                                       conky_window.drawable,
                                       conky_window.visual,
                                       conky_window.width,
                                       conky_window.height)
    end
    
    if not cs then
        return
    end
    
    local cr = cairo_create(cs)
    if not cr then
        if not is_modern then
            cairo_surface_destroy(cs)
        end
        return
    end
    
    -- Retrieve global CPU and RAM usage percentages
    local cpu_val = tonumber(conky_parse('${cpu cpu0}')) or 0
    local ram_val = tonumber(conky_parse('${memperc}')) or 0
    
    -- Center coords for circles: CPU (left) and RAM (right)
    -- Total window width is 380px, so 100 and 280 are perfectly balanced
    local center_y = 190
    
    -- CPU circular gauge
    draw_ring(cr, 100, center_y, 45, 8, cpu_val, "#89b4fa", "#89b4fa")
    draw_centered_text(cr, 100, center_y - 5, cpu_val .. "%", "Ubuntu", 16, "#cdd6f4", true)
    draw_centered_text(cr, 100, center_y + 15, "CPU", "Ubuntu", 10, "#a6adc8", false)
    
    -- RAM circular gauge
    draw_ring(cr, 280, center_y, 45, 8, ram_val, "#cba6f7", "#cba6f7")
    draw_centered_text(cr, 280, center_y - 5, ram_val .. "%", "Ubuntu", 16, "#cdd6f4", true)
    draw_centered_text(cr, 280, center_y + 15, "RAM", "Ubuntu", 10, "#a6adc8", false)
    
    -- Clean up
    cairo_destroy(cr)
    
    -- Only destroy the surface manually if we created it via Xlib (modern manages it itself)
    if not is_modern then
        cairo_surface_destroy(cs)
    end
end
