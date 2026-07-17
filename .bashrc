# /etc/skel/.bashrc

# EXPORT
export TERM="xterm-256color"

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
alias dosbox-x="flatpak run com.dosbox_x.DOSBox-X".
alias scrcpy="scrcpy --video-codec=h265 -m1920 --max-fps=120 -K"
alias ls="lsd"
alias la="lsd -lah"
alias lt="lsd --tree"
alias stow="stow --adopt ."
alias tmux-source="tmux source-file ~/.config/tmux/tmux.conf"
alias tmux="tmux new-session -s tmux-session"

# starship

fastfetch

eval "$(starship init bash)"
