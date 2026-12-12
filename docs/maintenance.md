# Maintenance

## Weekly

```bash
sudo dnf upgrade                     # patch
sudo dnf needs-restarting -r         # reboot needed?
systemctl --failed                   # anything broken?
df -h; df -i                         # space and inodes
sudo journalctl -p err -b            # errors since boot
./scripts/health-check.sh            # quick PASS/WARN summary
```

## After any change

1. Back up the config file first (`cp file file.bak`).
2. Change one thing.
3. Test it (`nginx -t`, `testparm`, `visudo -c`, `mount -a`, `findmnt --verify`).
4. Check it survives a reboot (`systemctl is-enabled`).
5. Write it in [CHANGELOG.md](../CHANGELOG.md).

## Backups (planned)

| Data | Copy 1 | Copy 2 | Copy 3 |
|------|--------|--------|--------|
| Family share (`/mnt/lab/family`) | SATA disk (live) | NVMe, nightly `rsync -aAX` via systemd timer | USB / off-site |
| Server config (`/etc`) | live | this repo's docs + project repos | |
