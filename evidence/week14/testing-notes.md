# Ansible Deployment and Testing

## Objective

Convert the Week 7 Bash installation script into
a declarative, idempotent Ansible playbook.

## Environment

- Host: CryoCore, Windows 11 Pro
- Hypervisor: Microsoft Hyper-V
- Controller: Linux Mint
- Ansible Core: 2.16.3
- Managed node: Ubuntu 26.04 LTS
- Hostname: week14-test
- Authentication: ED25519 SSH key

## Desired State

- Git, Micro, and Tmux installed
- Custom Bash aliases deployed
- Symbolic link created for .bash_aliases
- Existing regular aliases file backed up when necessary
- OpenSSH service enabled and active

## Troubleshooting

Initial deployment attempts failed while waiting
for the sudo privilege escalation prompt.

SSH connectivity and fact gathering succeeded.
Increasing the timeout did not resolve the issue.

Traditional sudo was installed and Ansible was
configured to use /usr/bin/sudo.ws.

A remote whoami test returned root, confirming
successful privilege escalation without disabling
sudo password authentication.

## Check Mode

SSH and Python were installed beforehand to
establish remote management connectivity.

Some tasks were skipped in check mode because
their prerequisites did not yet exist.

## Idempotence

The second successful deployment returned:

- ok=8
- changed=0
- unreachable=0
- failed=0
- skipped=1

Ansible declares the desired state and only makes
necessary changes, while imperative scripts must
explicitly implement their own state checks.

## Verification

- Git 2.53.0
- Micro 2.0.15
- Tmux 3.6
- Bash aliases symbolic link verified
- Custom ll alias verified
- SSH service enabled and active

