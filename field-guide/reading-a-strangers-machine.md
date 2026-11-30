# Reading a Stranger's Machine

## A Practical Linux System Investigation Field Guide

### Author: Matthew Walls
### Course: IT 186

## Introduction

An unfamiliar Linux machine can appear complicated,
but every system can be investigated using a structured
and repeatable process.

This guide provides a practical starting point for
understanding a Linux system without relying on prior
knowledge of its configuration.

The guiding principle is to observe first, understand
the environment, and then make informed changes.

## 1. Identify the Machine

    hostname
    whoami
    id
    uname -a
    cat /etc/os-release
    uptime

Determine the operating system, kernel, hostname,
current user, privileges, and system uptime.

## 2. Understand Hardware and Resources

    lscpu
    free -h
    lsblk -f
    df -h

Identify processor resources, available memory,
storage devices, filesystems, and disk utilization.

A full filesystem or exhausted memory can cause
problems that initially appear unrelated.

## 3. Understand the Filesystem

    pwd
    ls -la
    findmnt
    cat /etc/fstab

Identify important directories, mounted filesystems,
persistent mount configuration, and symbolic links.

Common Linux directories include:

- /etc: System configuration
- /home: User files
- /var: Logs and changing application data
- /usr: Installed software and resources
- /tmp: Temporary files

## 4. Inspect Users and Permissions

    id
    getent passwd
    getent group
    sudo -l

Determine which accounts exist, what permissions
the current user has, and which administrative
operations are authorized.

## 5. Inspect Network Configuration

    ip -br a
    ip route
    cat /etc/resolv.conf
    sudo ss -tulpn

Identify network interfaces, IP addresses, routes,
DNS configuration, and listening network services.

Test connectivity in stages:

1. Local interface
2. Default gateway
3. External IP address
4. DNS resolution
5. Application connectivity

## 6. Inspect Processes and Services

    ps aux
    systemctl --failed
    systemctl list-units --type=service --state=running

Identify running applications, active services,
and failed system components.

Investigate an individual service with:

    systemctl status SERVICE_NAME
    journalctl -u SERVICE_NAME

Replace SERVICE_NAME with the actual service.

## 7. Inspect Logs

    journalctl -b
    journalctl -b -p err
    journalctl --since today

Logs provide evidence about failures and can help
identify when a problem began.

Avoid assuming that the first error encountered
is the root cause.

## 8. Inspect Software and Scheduled Tasks

    dpkg -l
    apt list --upgradable
    crontab -l
    systemctl list-timers --all

Determine what software is installed, which updates
are available, and which automated jobs are scheduled.

## 9. Review Security Configuration

    sudo ufw status verbose
    sudo ss -tulpn
    sudo sshd -T
    last

Identify exposed services, firewall policies,
effective SSH configuration, and recent logins.

Some commands require administrative privileges
or software that may not be installed.

Unexpected services should be investigated before
being stopped or removed.

## 10. Diagnose Boot Problems

Follow the recovery ladder:

Firmware -> GRUB -> Kernel/PID 1 -> Services

Inspect disk UUIDs, filesystem configuration,
failed services, and boot logs.

See the storage and boot recovery runbook for a
more detailed recovery procedure.

## 11. Make Controlled Changes

Before modifying an unfamiliar system:

- Confirm authorization and system purpose.
- Record the original configuration.
- Create a backup or snapshot where appropriate.
- Make one controlled change at a time.
- Validate the result.
- Maintain a rollback procedure.

When compromise is suspected, isolate the machine
when authorized and preserve evidence before
attempting remediation.

## 12. Automate Repeatable Configuration

Use scripts or infrastructure-as-code tools to
document and reproduce known-good configurations.

Ansible describes the desired system state and
can configure a machine repeatedly without making
unnecessary changes.

Use check mode before deployment and verify
idempotence afterward.

## Investigation Summary Template

- System purpose:
- Hostname:
- Operating system:
- Kernel:
- Current user:
- Storage configuration:
- Network configuration:
- Listening services:
- Failed services:
- Security concerns:
- Observed symptoms:
- Evidence collected:
- Changes made:
- Verification results:
- Rollback procedure:

## Related Runbooks

- [Workstation Automation](../runbooks/01-workstation-automation.md)
- [Storage and Boot Recovery](../runbooks/02-storage-and-boot-recovery.md)
- [Network Troubleshooting](../runbooks/03-network-troubleshooting.md)

## Conclusion

Effective Linux administration is not about memorizing
every command. It is about understanding how systems
are organized, gathering reliable evidence, identifying
problems methodically, and making safe, repeatable changes.
