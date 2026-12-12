# Security baseline

| Control | State | How to check |
|---------|-------|--------------|
| SELinux | Enforcing; problems fixed with labels, ports or booleans, never by disabling | `getenforce`, `sudo ausearch -m avc -ts recent` |
| Firewall | firewalld, only needed services | `sudo firewall-cmd --list-all` |
| Remote access | WireGuard only; no SSH or SMB exposed to the internet | router port forwards: UDP 51820 only |
| SSH | Key-based login from my Mac | `sudo sshd -T \| grep -i passwordauthentication` |
| sudo | Admins via `wheel`; narrow rules in `/etc/sudoers.d/` written with `visudo` | `sudo -l -U <user>` |
| Share-only accounts | `/sbin/nologin` shell | `getent passwd <user>` |
| Password aging | Set per user with `chage`; defaults in `/etc/login.defs` | `sudo chage -l <user>` |
| systemd hardening | Drop-in overrides (e.g. `httpd.service.d/hardening.conf`) | `systemctl cat <unit>` |
| Logs | `/var/log` and `/var/log/audit` on separate partitions | `df -h /var/log /var/log/audit` |
| Secrets | Private keys exist only on their own device; none in git | `.gitignore` covers `*.key`, `*wg*.conf` |

## Lessons learned

- **Exposed key:** a WireGuard private key was pasted while asking for help. It was rotated from the LAN, swapped in without printing it, verified by deriving the public key, all peers were updated, and old key files and backups were deleted.
- **Stray keys:** a copy of a key ended up in a home folder during the rotation. Rule now: a private key lives in exactly one place.
- **Leftover accounts:** two old test accounts with bash shells were found with `awk -F: '$3>=1000' /etc/passwd`. Review accounts regularly.

## Planned

- Nessus Essentials scans and fixing findings
- Re-checking audit rules after reboot
- Regular review of enabled services and open ports
