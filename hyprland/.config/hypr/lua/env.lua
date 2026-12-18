-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/

hl.env("XCURSOR_SIZE", "36")
hl.env("HYPRCURSOR_SIZE", "36")
hl.env("_JAVA_AWT_WM_NONREPARENTING", "1")
hl.env("HYPRSHOT_DIR", os.getenv("HOME") .. "/Images/Captures")

-- # See https://wiki.hypr.land/Configuring/Environment-variables/
hl.env("XDG_SESSION_TYPE", "wayland")
-- Desactivadas en portátil híbrido (AMD iGPU + NVIDIA dGPU) para evitar
-- despertar la NVIDIA con RTD3 al lanzar apps de escritorio (como Steam):
-- hl.env("LIBVA_DRIVER_NAME", "nvidia")
-- hl.env("GBM_BACKEND", "nvidia-drm")
-- hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")

--# Si hay parpadeos, activar esta var
hl.env("ELECTRON_OZONE_PLATFORM_HINT","auto")
