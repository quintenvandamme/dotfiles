# Dotfiles

My personal dotfiles, managed with [Ansible](https://www.ansible.com/).

## Table of Contents

- [pre-requisites](#pre-requisites)
- [Installation](#installation)

## Showcase

![Desktop-1](images/desktop-1.png)
![Desktop-2](images/desktop-2.png)

## pre-requisites

To install the dotfiles, you will need to have [Ansible](https://www.ansible.com/) installed on your system. The easiest way to do this is to use a virtual environment.

```bash
cd ansible
python3 -m venv .venv
source .venv/bin/activate.fish
pip install -r requirements.txt
```

## Installation

To install the dotfiles, run the following command:

```bash
cd ansible && ansible-playbook -e @vault.yml -i inventory.yml site.yml --ask-become-pass
```

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
