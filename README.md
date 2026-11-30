# Linux Systems Administration Portfolio

**Matthew Walls | Information Technology Student**

## Overview

This repository demonstrates practical Linux systems
administration, infrastructure automation, networking,
security, and technical troubleshooting skills developed
through IT 186 coursework at Southern West Virginia
Community and Technical College.

The portfolio emphasizes hands-on implementation,
repeatable procedures, technical documentation,
and evidence-based verification.

## Technical Skills

- Linux command-line administration
- Bash scripting and automation
- Ansible and Infrastructure as Code
- Git and GitHub version control
- SSH and remote administration
- Linux storage and filesystem management
- System recovery and troubleshooting
- TCP/IP networking and DNS
- Nginx web server administration
- UFW firewall configuration
- Cron and systemd scheduled tasks
- Microsoft Hyper-V virtualization
- Markdown technical documentation

## Featured Project: Infrastructure as Code

The Week 14 cornerstone project converts an imperative
Bash installation script into a declarative Ansible
playbook that provisions a Linux workstation.

The playbook manages:

- Git, Micro, and Tmux installation
- Bash aliases and symbolic links
- Existing configuration backups
- OpenSSH installation and service state

### Deployment Results

| Test | OK | Changed | Failed |
| --- | ---: | ---: | ---: |
| Check mode | 5 | 2 | 0 |
| Initial deployment | 8 | 4 | 0 |
| Second deployment | 8 | 0 | 0 |

The second deployment demonstrated idempotence
by completing with zero changes.

Ansible declares the desired state of a system,
while imperative scripts must explicitly implement
their own checks to avoid unnecessary changes.

### Project Files

- [Ansible Playbook](ansible/setup.yml)
- [Original Bash Script](ansible/install-original.sh)
- [Managed Bash Aliases](ansible/files/.bash_aliases)
- [Testing and Troubleshooting Notes](evidence/week14/testing-notes.md)

## Deployment Evidence

- [Dry Run Transcript](evidence/week14/ansible-check.txt)
- [Initial Deployment](evidence/week14/ansible-first-run.txt)
- [Idempotence Verification](evidence/week14/ansible-second-run.txt)
- [Workstation Verification](evidence/week14/workstation-verification.txt)

## Professional Runbooks

Reusable technical procedures developed from
hands-on Linux administration labs.

| Runbook | Description |
| --- | --- |
| [Workstation Automation](runbooks/01-workstation-automation.md) | Bash scripting, package installation, dotfiles, and repeatability |
| [Storage and Boot Recovery](runbooks/02-storage-and-boot-recovery.md) | Filesystems, UUIDs, fstab, and system recovery |
| [Network Troubleshooting](runbooks/03-network-troubleshooting.md) | Networking, DNS, Nginx, and firewall troubleshooting |

## Reading a Stranger's Machine

A practical field guide for investigating an unfamiliar
Linux system through structured observation, evidence
collection, troubleshooting, and controlled changes.

[Read the Linux System Investigation Field Guide](field-guide/reading-a-strangers-machine.md)

## Personal Workflow Automation

The Week 13 project demonstrates automated organization
of downloaded files using Bash scripting and Cron.

[Explore the Downloads Organizer](week13-personal-workflow/)

## Semester Journal

The original course journal documents foundational
Linux concepts, lab activities, troubleshooting,
and technical development throughout the semester.

[Read the Semester Journal](journal.md)

## Lab Environment

- Windows 11 Pro host
- Microsoft Hyper-V
- Linux Mint Ansible controller
- Ubuntu 26.04 LTS managed workstation
- Ansible Core 2.16.3
- ED25519 SSH authentication

## Administration Philosophy

My approach to systems administration is to observe
before modifying, understand the root cause of problems,
document changes, preserve recovery options, and verify
results rather than relying on assumptions.

## About Me

I am an Information Technology student with professional
experience in property appraisal, public service,
quality assurance, and technical problem-solving.

I am developing my skills in Linux administration,
networking, infrastructure automation, and cybersecurity
with the goal of pursuing a career in information technology.

This portfolio demonstrates my ability to apply technical
knowledge to practical problems and document solutions
that others can understand and reproduce.
