# Dotfiles

## Usage

```bash
cd ansible
python3 -m venv .venv
source .venv/bin/activate.fish
python install -r requirements.txt
```

```bash
cd ansible
ansible-playbook -e @vault.yml -i inventory.yml site.yml --ask-become-pass
```

```bash
stow --adopt -t $HOME .
```
