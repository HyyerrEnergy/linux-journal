# Ansible Workstation Provisioning

## Requirements

- Ansible installed on the controller
- Debian-based Linux target with systemd
- Python 3 installed on the target
- SSH connectivity to the target
- An administrative user with sudo privileges

## Inventory Configuration

Copy inventory.example.ini to inventory.ini.

Update the target IP address, username, SSH key path,
and Python interpreter as needed.

The actual lab inventory is excluded from version control.

## Usage

Run these commands from the repository root.

### Verify Connectivity

    ansible all -i ansible/inventory.ini -m ping

### Validate Syntax

    ansible-playbook -i ansible/inventory.ini ansible/setup.yml --syntax-check

### Dry Run

    ansible-playbook -i ansible/inventory.ini ansible/setup.yml --check --diff --ask-become-pass

### Deploy

    ansible-playbook -i ansible/inventory.ini ansible/setup.yml --ask-become-pass

### Verify Idempotence

Repeat the deployment command and confirm changed=0.

## Compatibility Note

During testing, Ansible Core 2.16.3 experienced a
privilege escalation prompt timeout on Ubuntu 26.04.

Using traditional sudo through the inventory variable
ansible_become_exe=/usr/bin/sudo.ws resolved the issue.

This setting requires the traditional sudo executable
to be installed on the managed machine.

## Check Mode Limitations

Some tasks are skipped during check mode because
their prerequisites may not exist until deployment.

Review the proposed changes before running the playbook
and verify the final configuration afterward.

## Security

Never store passwords, authentication tokens, or
private SSH keys in this repository.
