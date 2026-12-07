# path
set PATH /home/quinten/.cargo/bin $PATH

# Exports
set fish_greeting                                 # Supresses fish's intro message
set TERM "xterm-256color"                         # Sets the terminal type
set EDITOR "nano"
set VISUAL "nano"

# Dotfiles
set DOTFILES_DIR "/home/quinten/git/dotfiles"
set DOTFILE_ANSIBLE_DIR "$DOTFILES_DIR/ansible"
set DOTFILES_VENV "$DOTFILE_ANSIBLE_DIR/.venv"

# aliases
alias sync="source $DOTFILES_VENV/bin/activate.fish && ansible-playbook -e @$DOTFILE_ANSIBLE_DIR/vault.yml --vault-password-file $DOTFILE_ANSIBLE_DIR/.vault_pass -i $DOTFILE_ANSIBLE_DIR/inventory.yml $DOTFILE_ANSIBLE_DIR/site.yml --ask-become-pass --tags portage-sync --limit zenbook && deactivate"
alias update="source $DOTFILES_VENV/bin/activate.fish && ansible-playbook -e @$DOTFILE_ANSIBLE_DIR/vault.yml --vault-password-file $DOTFILE_ANSIBLE_DIR/.vault_pass -i $DOTFILE_ANSIBLE_DIR/inventory.yml site.yml --ask-become-pass --tags update --skip-tags flatpak,appimage,cargo --limit zenbook && deactivate"
alias full_update="source $DOTFILES_VENV/bin/activate.fish && ansible-playbook -e @$DOTFILE_ANSIBLE_DIR/vault.yml --vault-password-file $DOTFILE_ANSIBLE_DIR/.vault_pass -i $DOTFILE_ANSIBLE_DIR/inventory.yml $DOTFILE_ANSIBLE_DIR/site.yml --ask-become-pass --tags update --limit zenbook && deactivate"
alias flatpak_update="source $DOTFILES_VENV/bin/activate.fish && ansible-playbook -e @$DOTFILE_ANSIBLE_DIR/vault.yml --vault-password-file $DOTFILE_ANSIBLE_DIR/.vault_pass -i $DOTFILE_ANSIBLE_DIR/inventory.yml $DOTFILE_ANSIBLE_DIR/site.yml --ask-become-pass --tags flatpak --limit zenbook && deactivate"
alias appimage_update="source $DOTFILES_VENV/bin/activate.fish && ansible-playbook -e @$DOTFILE_ANSIBLE_DIR/vault.yml --vault-password-file $DOTFILE_ANSIBLE_DIR/.vault_pass -i $DOTFILE_ANSIBLE_DIR/inventory.yml $DOTFILE_ANSIBLE_DIR/site.yml --ask-become-pass --tags appimage --limit zenbook && deactivate"
alias extra_update="source $DOTFILES_VENV/bin/activate.fish && ansible-playbook -e @$DOTFILE_ANSIBLE_DIR/vault.yml --vault-password-file $DOTFILE_ANSIBLE_DIR/.vault_pass -i $DOTFILE_ANSIBLE_DIR/inventory.yml $DOTFILE_ANSIBLE_DIR/site.yml --ask-become-pass --tags update --skip-tags portage --limit zenbook && deactivate"
alias stow_dotfiles="source $DOTFILES_VENV/bin/activate.fish && ansible-playbook -e @$DOTFILE_ANSIBLE_DIR/vault.yml --vault-password-file $DOTFILE_ANSIBLE_DIR/.vault_pass -i $DOTFILE_ANSIBLE_DIR/inventory.yml $DOTFILE_ANSIBLE_DIR/site.yml --ask-become-pass --tags stow --limit zenbook && deactivate"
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
alias codium="/home/quinten/AppImages/vscodium.appimage"
alias matrix="r-matrix -r"
alias sudo="sudo -p ' Wachtwoord: '"
alias cat="highlight"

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

starship init fish | source
