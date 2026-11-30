# Linux Workstation Automation

## Purpose

Automate the installation of common Linux tools and
deployment of personalized shell configuration.

## Prerequisites

- Debian-based Linux distribution
- Bash shell
- Internet connectivity
- Sudo privileges
- Access to the dotfiles repository

## Procedure

1. Update the package index.

    sudo apt update

2. Install the required tools.

    sudo apt install -y git micro tmux shellcheck

3. Clone the dotfiles repository.

    git clone https://github.com/HyyerrEnergy/linux-dotfiles.git
    cd linux-dotfiles

4. Inspect the installation script before execution.

    cat install.sh

5. Check the script for common Bash errors.

    shellcheck install.sh

6. Make the script executable and run it.

    chmod +x install.sh
    ./install.sh

7. Run the script again to test repeatability.

    ./install.sh

## Verification

    git --version
    micro --version
    tmux -V
    ls -l ~/.bash_aliases
    cat ~/.bash_aliases
    source ~/.bash_aliases
    alias ll

The required packages should be installed and the
Bash aliases file should point to the managed dotfile.

## Troubleshooting

- Check the shebang if ShellCheck reports errors.
- Verify sudo privileges if package installation fails.
- Check GitHub authentication if a push fails.
- Inspect existing dotfiles before replacing them.

## Safety

Review scripts before executing them. Preserve existing
configuration files and never commit authentication
tokens or private SSH keys.

## Infrastructure as Code

The Week 14 Ansible playbook provides a declarative
alternative to this imperative installation script.

See [Ansible playbook](../ansible/setup.yml).

## Source

IT 186 Week 7 - Bash Scripting and GitHub.
