return function(programs)
    local mainMod = "SUPER"

    -- Toggle keyboard layouts.
    hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd("hyprctl switchxkblayout all next"))

    hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(programs.terminal))
    hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd(programs.menu))
    hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(programs.fileManager))
    hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(programs.webBrowser))
    hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exec_cmd("wofi-power-menu"))

    hl.bind(mainMod .. " + F", hl.dsp.window.float({ action = "toggle" }))
    hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ action = "toggle" }))
    hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
    hl.bind(mainMod .. " + O", hl.dsp.layout("togglesplit"))

    hl.bind(mainMod .. " + C", hl.dsp.window.close())

    -- Screen capture.
    hl.bind("Print", hl.dsp.exec_cmd("hyprshot -m region"))
    hl.bind("ALT + Print", hl.dsp.exec_cmd("hyprshot -m window"))
    hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd("hyprshot -m output"))
    hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("hyprshot -m region -- clipboard-only"))

    -- Move focus with mainMod + Vim keys, preserving the existing mapping.
    hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "l" }))
    hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "r" }))
    hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "u" }))
    hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "d" }))

    -- Switch workspaces and move active windows with mainMod + [0-9].
    for i = 1, 10 do
        local key = i % 10
        hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
        hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
    end

    hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))

    hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
    hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

    hl.bind("ALT + mouse:272", hl.dsp.window.drag(), { mouse = true })
    hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

    local lockedRepeat = { locked = true, repeating = true }
    hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), lockedRepeat)
    hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), lockedRepeat)
    hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), lockedRepeat)
    hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), lockedRepeat)
    hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), lockedRepeat)
    hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), lockedRepeat)

    local locked = { locked = true }
    hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), locked)
    hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), locked)
    hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), locked)
    hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), locked)
end
