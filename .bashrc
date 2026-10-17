# /etc/skel/.bashrc

# Exports
export TERM="xterm-256color"
export EDITOR=hx
export VISUAL=hx

# Python venv's
export PYTHONPATH="${PYTHONPATH}:/home/quinten/hass-cli-venv/lib/python-3.14.6/site-packages/"

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# history
HISTFILE=~/.history
HISTSIZE=100000
SAVEHIST=100000

# aliases
alias sync="sudo emerge --sync --quiet"
alias update='sudo emerge --ask --verbose --update --deep @world'
alias full_update="sudo emerge --sync --quiet && sudo emerge --verbose --update --deep @world && flatpak update -y"
alias arch_update="sudo pacman -Syu --noconfirm; flatpak update -y;yay --save --answerclean All --answerdiff All;appimage-update"
alias dosbox-x="flatpak run com.dosbox_x.DOSBox-X".
alias scrcpy="scrcpy --video-codec=h265 -m1920 --max-fps=120 -K"
alias ls="eza -lh --level=2 --git --icons"
alias la="eza -lah --level=2 --git --icons"
alias lt="eza -laTh --level=2 --git --icons"
alias tmux-source="tmux source-file ~/.config/tmux/tmux.conf"
alias tmux="tmux new-session -s tmux-session"
alias firefox="firefox-bin"
alias brave="flatpak run com.brave.Browser"

# starship

fastfetch

eval "$(starship init bash)"
