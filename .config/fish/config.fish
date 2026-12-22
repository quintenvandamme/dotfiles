# path
set PATH /home/quinten/.cargo/bin $PATH
set PATH /home/quinten/.local/bin $PATH
set PATH /home/quinten/.bun/bin $PATH

# Exports
set fish_greeting                                 # Supresses fish's intro message
set TERM "xterm-256color"                         # Sets the terminal type
set EDITOR "nano"
set VISUAL "nano"

# Ansible
set HOSTNAME $hostname

# fzf
set -Ux FZF_DEFAULT_OPTS '--border=rounded'
set -Ux FZF_DEFAULT_COMMAND 'fd --type f'
set fzf_preview_dir_cmd eza --all --color=always

# Dotfiles
set DOTFILES_DIR "/home/quinten/git/dotfiles"
set DOTFILE_ANSIBLE_DIR "$DOTFILES_DIR/ansible"

# Colors
set fish_color_autosuggestion '#4c4cfa'

# aliases
alias an_sync="ansible-playbook -e @$DOTFILE_ANSIBLE_DIR/vault.yml --vault-password-file $DOTFILE_ANSIBLE_DIR/.vault_pass -i $DOTFILE_ANSIBLE_DIR/inventory.yml $DOTFILE_ANSIBLE_DIR/site.yml --ask-become-pass --tags portage-sync --limit $HOSTNAME"
alias an_update="ansible-playbook -e @$DOTFILE_ANSIBLE_DIR/vault.yml --vault-password-file $DOTFILE_ANSIBLE_DIR/.vault_pass -i $DOTFILE_ANSIBLE_DIR/inventory.yml $DOTFILE_ANSIBLE_DIR/site.yml --ask-become-pass --tags update --skip-tags flatpak,appimage,cargo --limit $HOSTNAME"
alias an_full_update="ansible-playbook -e @$DOTFILE_ANSIBLE_DIR/vault.yml --vault-password-file $DOTFILE_ANSIBLE_DIR/.vault_pass -i $DOTFILE_ANSIBLE_DIR/inventory.yml $DOTFILE_ANSIBLE_DIR/site.yml --ask-become-pass --tags update --limit $HOSTNAME"
alias an_flatpak_update="ansible-playbook -e @$DOTFILE_ANSIBLE_DIR/vault.yml --vault-password-file $DOTFILE_ANSIBLE_DIR/.vault_pass -i $DOTFILE_ANSIBLE_DIR/inventory.yml $DOTFILE_ANSIBLE_DIR/site.yml --ask-become-pass --tags flatpak --limit $HOSTNAME"
alias an_appimage_update="ansible-playbook -e @$DOTFILE_ANSIBLE_DIR/vault.yml --vault-password-file $DOTFILE_ANSIBLE_DIR/.vault_pass -i $DOTFILE_ANSIBLE_DIR/inventory.yml $DOTFILE_ANSIBLE_DIR/site.yml --ask-become-pass --tags appimage --limit $HOSTNAME"
alias an_extra_update="ansible-playbook -e @$DOTFILE_ANSIBLE_DIR/vault.yml --vault-password-file $DOTFILE_ANSIBLE_DIR/.vault_pass -i $DOTFILE_ANSIBLE_DIR/inventory.yml $DOTFILE_ANSIBLE_DIR/site.yml --ask-become-pass --tags update --skip-tags portage --limit $HOSTNAME"
alias an_stow_dotfiles="ansible-playbook -e @$DOTFILE_ANSIBLE_DIR/vault.yml --vault-password-file $DOTFILE_ANSIBLE_DIR/.vault_pass -i $DOTFILE_ANSIBLE_DIR/inventory.yml $DOTFILE_ANSIBLE_DIR/site.yml --ask-become-pass --tags stow --limit $HOSTNAME"
alias arch_update="sudo pacman -Syu --noconfirm; flatpak update -y;yay --save --answerclean All --answerdiff All;appimage-update"
alias dosbox-x="flatpak run com.dosbox_x.DOSBox-X".
alias scrcpy="scrcpy --video-codec=h265 -m1920 --max-fps=120 -K"
alias ls="eza -lh --level=2 --git --header --icons"
alias la="eza -lah --level=2 --git --header --icons"
alias lt="eza -laTh --level=2 --git --header --icons"
alias tmux-source="tmux source-file ~/.config/tmux/tmux.conf"
alias tmux="zellij"
alias codium="/home/quinten/.local/bin/vscodium.appimage"
alias matrix="r-matrix -r"
alias sudo="sudo -p ' Wachtwoord: '"
alias grep="rg"
alias find="fd"
alias cd="z"
alias cat="bat --paging=never"
alias du="dust"
alias tail="tspin"
alias rm="rm -rf --preserve-root"
alias cp="cp -r"
alias mkdir="mkdir -p"
alias tree="eza -T -L 5"
alias zed="zedit-bin"
alias update_discord_phoenix="curl -fsSL https://assets.sunbird.tools/plugins/install-discord.sh | sh"

# git
alias staged-add="git add"
alias staged-rm="git restore --staged"

# webdev
alias http_server="python -m http.server"

# yt-dl
alias yt-dl-best="yt-dlp -f bestvideo+bestaudio -t mp4"

if status is-interactive
# Commands to run in interactive sessions can go here
end

# bell backspace sound
function backspace_with_bell
    if test (commandline -C) -eq 0
        printf '\a'
    else
        commandline -f backward-delete-char
    end
end

function fish_user_key_bindings
    bind backspace backspace_with_bell
end

fzf --fish | source
zoxide init fish | source
starship init fish | source
