# Hollow Creek Outfitters — IT Runbook
Matthew Walls | IT 186 | December 7, 2026

## Systems and access

| VM | System | Address | Role |
|---|---|---|---|
| 580 | fw | 10.186.5.1 | OPNsense, routing and Unbound DNS |
| 581 | desk | 10.186.5.5 | KDE office workstation |
| 582 | shop01 | 10.186.5.10 | Retired, powered off; rollback and historical backups |
| 583 | new01 | 10.186.5.20 | Debian 13 production services |

The inventory website is `http://inventory.hollowcreek.lan`; office files are at `smb://office.hollowcreek.lan/office`. Both business names point to new01. Keep shop01 and its disks; do not delete it. Work only on VMs 580–583. From desk, connect with `ssh student@10.186.5.20` using the configured SSH key. Use `sudo` for administrative actions. Do not publish passwords, private keys, password hashes, business data, or the access card.

## Service inventory and routine checks

| Component | Location |
|---|---|
| Nginx reverse proxy | `/etc/nginx/sites-available/inventory` (enabled via symlink) |
| Gunicorn/Flask | `/opt/inventory/app.py`, `/etc/systemd/system/inventory.service`, localhost TCP 8000 |
| Database | MariaDB, database `inventory`, table `items` |
| Database application credentials | `/etc/inventory.env` (root-only, mode 600); account `invapp` |
| Office share | `/srv/office`, `/etc/samba/smb.conf`, group `office` |
| Backup disk | `/dev/sdb`, label `hcbackup`, mounted at `/mnt/backup` via fstab |
| Backup task | `/usr/local/sbin/shop-backup`, root crontab at 01:30 server local time |

```bash
systemctl is-active nginx inventory mariadb smbd cron
sudo nginx -t
sudo testparm -s
sudo ufw status verbose
sudo sshd -T | grep -E 'permitrootlogin|passwordauthentication'
df -h / /mnt/backup
sudo mariadb inventory -e 'SELECT COUNT(*) FROM items;'
```

At migration, both databases contained 64 rows; the count will change with normal business use. From desk, use `getent hosts inventory.hollowcreek.lan office.hollowcreek.lan` and check both business services. Test read and write access with a disposable file, never a real invoice. UFW should permit SSH from desk and HTTP/Samba from the office LAN. Root and password SSH authentication are disabled; confirm key access before changing SSH settings. Gunicorn and the database should not be exposed to the LAN.

## Backup operations

The script verifies that `/mnt/backup` is mounted, sets a restrictive umask, and creates timestamped compressed database and office archives. It is executed as root. The daily cron entry is `30 1 * * * /usr/local/sbin/shop-backup`. The script was run manually and produced both archives; unattended execution and a complete restoration have not been demonstrated.

```bash
findmnt /mnt/backup
sudo /usr/local/sbin/shop-backup
sudo ls -lh /mnt/backup
sudo gzip -t /mnt/backup/*.gz
sudo crontab -l
systemctl is-active cron
```

Stop if the backup mount is missing. Check `journalctl -u cron` and available space if scheduled jobs fail. The current script does not implement retention or automatic alerts; monitor disk usage and arrange an approved retention and off-site backup policy. Historical archives (4.2 GB) remain on shop01's separate disk; plan a secure copy before disposing of it.

## Restore procedure (not yet tested end to end)

Select a matching, known-good pair of `db-<timestamp>.sql.gz` and `office-<timestamp>.tar.gz` files. Verify both with `gzip -t` and inspect the tar archive with `tar -tzf`. Do not overwrite live data while testing. Run the following in a root shell (`sudo -i`), substituting the actual timestamp:

```bash
S=REPLACE_WITH_TIMESTAMP
gzip -t /mnt/backup/db-$S.sql.gz /mnt/backup/office-$S.tar.gz
mariadb -e 'CREATE DATABASE inventory_restore_test;'
set -o pipefail
zcat /mnt/backup/db-$S.sql.gz | mariadb inventory_restore_test
mariadb inventory_restore_test -e 'SELECT COUNT(*) FROM items;'
T=$(mktemp -d /var/tmp/hc-restore.XXXXXX)
tar -xzf /mnt/backup/office-$S.tar.gz -C "$T"
ls -l "$T/office"
```

Use a fresh test database name if that name already exists. Inspect representative records and files. For a production restore, first obtain approval, stop inventory and Samba writes, take a snapshot and a fresh backup of current data, preserve it separately, and restore the selected database and office files to the original locations with ownership/permissions preserved. Confirm the `invapp` grants remain correct. Restart services and verify from desk before releasing the maintenance window. Never delete the current production files before recovery data is validated. Remove test artifacts only after review.

## Add an office user

As administrator, choose a unique username in place of `newuser`:

```bash
sudo useradd -M -G office -s /usr/sbin/nologin newuser
sudo smbpasswd -a newuser
id newuser
sudo pdbedit -L
```

Set a unique password privately; test SMB access from desk. Office users do not need shell or sudo access. Disable departing users with `sudo smbpasswd -d newuser` and expire their Linux accounts. Existing users are `carla` and `front`; both belong to `office`.

## Troubleshooting and rollback

- 502: check `getent hosts` on desk, `systemctl is-active nginx inventory mariadb`, and `sudo journalctl -u inventory -n 30`. Check database connectivity and root disk space. A stopped old backend or stale DNS can cause a 502.
- SMB timeout: check DNS, `systemctl is-active smbd nmbd`, `sudo ufw status`, and `sudo ss -lntp | grep 445`. The LAN-restricted Samba UFW profile was added after a timeout. Use `smb://front@office.hollowcreek.lan/office` and the new Samba password for authentication problems.
- Rollback: freeze writes, preserve and reconcile any data changed on new01, then power on shop01, verify its backup disk and start `inventory` and `smbd`. In OPNsense Unbound DNS Overrides, change only `inventory` and `office` back to 10.186.5.10. Apply and flush desk DNS caches (`sudo resolvectl flush-caches`). Verify both services before allowing writes. Do not blindly roll back a snapshot over newer business data. shop01 had a suspected compromise, so use rollback only as a temporary emergency measure with approval.

## Open items

- Rotate reused application and default router credentials, coordinate firmware upgrades with the instructor, and review broad LAN rules and lab-required WAN SSH forwarding; do not break classroom access.
- Investigate the remaining old root support key pair, suspicious executable provenance and possible log gaps; preserve old VM as evidence. Do not copy its system credentials or binaries.
- Establish backup retention, alerts, off-site copies and a documented full restore test. Verify mount and firewall persistence across a maintenance reboot. Remove unnecessary migration staging copies securely once the instructor approves.
- Scanner guest share disabled; coordinate an authenticated copier account or a restricted alternative. Verify SMB write access if not already documented; review application HTTP/TLS and authentication needs.
- Verify IPv6 policy and periodic security updates; configure the DHCP search domain if short names are needed.

