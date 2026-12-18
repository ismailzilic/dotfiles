
source "${HOME}/dotfiles/zsh/.zsettings.sh"
source "${HOME}/dotfiles/zsh/.zenv.sh"
source "${HOME}/dotfiles/zsh/.zaliases.sh"
source "${HOME}/dotfiles/zsh/.zplugins.sh"

# Opencode
case ":${PATH}:" in
	*":${HOME}/.opencode/bin:"*) ;;
	*) export PATH="${HOME}/.opencode/bin:${PATH}" ;;
esac
