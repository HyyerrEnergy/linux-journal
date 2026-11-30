# Linux Storage and Boot Recovery

## Purpose

Diagnose Linux storage, filesystem mounting, and
boot failures caused by invalid configuration.

## Prerequisites

- Linux system or virtual machine
- Administrative access
- Console or recovery environment access
- Current backup or hypervisor checkpoint

## Recovery Ladder

Firmware -> GRUB -> Kernel/PID 1 -> Services

Identify which stage of the boot process is failing
before making configuration changes.

## Procedure

1. Identify available storage devices and filesystems.

    lsblk -f
    sudo blkid
    df -h

2. Inspect persistent mount configuration.

    cat /etc/fstab

3. Compare configured UUIDs with actual disk UUIDs.

4. Inspect boot and service errors.

    systemctl --failed
    journalctl -b -p err
    findmnt

5. If the root filesystem is read-only in recovery mode,
   remount it as read-write.

    mount -o remount,rw /

6. Back up the filesystem table before editing.

    sudo cp /etc/fstab /etc/fstab.backup

7. Correct the invalid UUID or comment out the
   incorrect nonessential mount entry.

    sudo nano /etc/fstab

8. Validate the corrected configuration.

    sudo findmnt --verify
    sudo systemctl daemon-reload
    sudo mount -a

9. Reboot only after configuration checks succeed.

    sudo reboot

## Verification

    lsblk -f
    findmnt
    df -h
    systemctl --failed

Confirm that required filesystems are mounted and
that the system boots normally.

## Lab Scenario

The original Linux Mint VM contained an 80 GB system
disk and a separate 5 GB ext4 data disk mounted at /data.

An incorrect UUID in /etc/fstab caused a mount
dependency failure and delayed system startup.

Correcting the invalid entry restored normal operation.
The Hyper-V checkpoint was also restored after testing.

## Rollback

Restore the backed-up fstab configuration if appropriate,
or restore the known-good virtual machine checkpoint.

## Safety

Do not format disks or remove essential mount entries
without verifying their purpose. Never intentionally
break a production system to practice recovery.

## Source

IT 186 Week 9 - Recovery and Field Guide.
