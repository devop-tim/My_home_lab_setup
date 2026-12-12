# Services

| Service | Unit | Port | Purpose |
|---------|------|------|---------|
| SSH | `sshd` | TCP 22 | Remote administration |
| WireGuard | `wg-quick@wg0` | UDP 51820 | Remote access VPN |
| Samba | `smb` | TCP 445 | Family file server (Family + Private shares) |
| Web lab | `nginx` | TCP 80 | Hosts the Net lab page at `/netlab/` for SELinux practice |
| Time sync | `chronyd` | UDP 123 (client) | Keeps the clock right |
| Practice | `heartbeat` | none | Custom unit from RHCSA week 1 (Restart=on-failure, drop-in override) |

Check what is really running:

```bash
systemctl list-units --type=service --state=running
systemctl list-unit-files --state=enabled
sudo ss -tulnp
```

## Notes per service

### Samba
Full setup, SELinux labels, scripts and troubleshooting: [rhel-samba-home-nas](https://github.com/devop-tim/rhel-samba-home-nas).

### nginx web lab
- Content in `/usr/share/nginx/html/netlab/`, labelled `httpd_sys_content_t` with `restorecon`.
- Used to practise SELinux: the `mv` label trap, `chcon` vs `semanage fcontext`, custom ports with `semanage port`.
- Only one web server may own port 80. An earlier httpd/nginx port conflict was solved by masking the unused one (`ss -tlnp` showed who held the port).

### heartbeat (practice unit)
- `/etc/systemd/system/heartbeat.service` runs a small script that logs every 30 seconds.
- Used to learn `Restart=on-failure`, `kill -9` vs `kill -15`, drop-ins (`systemctl edit`) and a limited sudo rule for the `robotics` group.
