-- User scripts (~/.local/bin, stowed from ~/dotfiles/.local/bin).
-- Setting PATH here ensures they are available to keybind commands and autostarted processes.
local user_bin = os.getenv("HOME") .. "/.local/bin"
local path = os.getenv("PATH") or ""

if not string.find(":" .. path .. ":", ":" .. user_bin .. ":", 1, true) then
    path = user_bin .. ":" .. path
end

hl.env("PATH", path)

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- Toolkit Backed Variables
hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("SDL_VIDEODRIVER", "wayland")
hl.env("CLUTTER_BACKEND", "wayland")

-- XDG Specifications
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

-- Qt Variables
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("QT_QPA_PLATFORMTHEME", "qt5ct")
