-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("_JAVA_AWT_WM_NONREPARENTING", "1")
hl.env("HYPRSHOT_DIR", os.getenv("HOME") .. "/Images/Captures")

-- # See https://wiki.hypr.land/Configuring/Environment-variables/
hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("GBM_BACKEND", "nvidia-drm")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")

--# Si hay parpadeos, activar esta var
hl.env("ELECTRON_OZONE_PLATFORM_HINT","auto")
