# User scripts live in ~/.local/bin (symlinked to ~/dotfiles/.local/bin). Arch's
# /etc/profile only appends /usr/local/bin, so this has to be added by hand.
#
# Hyprland is exec'd below and therefore inherits this PATH, which is how waybar
# modules and keybind commands resolve by bare name.
case ":${PATH}:" in
	*":${HOME}/.local/bin:"*) ;;
	*) export PATH="${HOME}/.local/bin:${PATH}" ;;
esac

if [[ -z "$DISPLAY" ]] && [[ "$(tty)" = "/dev/tty1" ]]; then
    exec start-hyprland
fi
