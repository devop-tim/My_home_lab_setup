# Hardware and storage

## Server

| Item | Value |
|------|-------|
| Machine | Lenovo ThinkCentre |
| OS | Red Hat Enterprise Linux 10.2 |
| Disk 1 | 477 GB NVMe (`nvme0n1`): operating system |
| Disk 2 | 931 GB SATA (`sda`): data, temp and logs |
| Client | MacBook Air (SSH and WireGuard) |

Run `scripts/inventory.sh` to print CPU, memory and disk details for this table.

## Disk layout

```
nvme0n1                 477 GB   operating system
├─ nvme0n1p1            600 MB   /boot/efi
├─ nvme0n1p2              2 GB   /boot
└─ nvme0n1p3            474 GB   LVM physical volume
   ├─ rhel-root          70 GB   /
   ├─ rhel-swap        15.7 GB   [SWAP]
   └─ rhel-home         389 GB   /home

sda                     931 GB   data
├─ sda1                  20 GB   /tmp
├─ sda2                  40 GB   (unused, kept for LVM practice)
├─ sda3                  20 GB   /var/log
├─ sda4                  10 GB   /var/log/audit
└─ sda5                 842 GB   /mnt/lab  (XFS)
```

## Design decisions

| Decision | Why |
|----------|-----|
| OS on NVMe with LVM | Fast boot and package operations; LVM lets volumes grow later. |
| `/tmp`, `/var/log`, `/var/log/audit` on their own partitions | A runaway log or temp file can't fill `/`. A full audit log can't take down the system. |
| Shared data on `/mnt/lab` (XFS, 842 GB) | The root volume had only about 24 GB free; photos and documents need room. |
| Mounted by UUID in `/etc/fstab` | Device names like `sda` can change between boots; UUIDs don't. |
| No `nofail` on `/mnt/lab` | If the data disk is missing, boot stops instead of services writing to an empty folder on `/`. |
| Two physical disks | The NVMe can hold a backup copy of the SATA data (planned). |

## Useful commands

```bash
lsblk -f                  # disks, filesystems, mount points
df -h                     # free space
df -i                     # inode usage
findmnt --verify          # check /etc/fstab for mistakes
sudo lvs; sudo vgs        # LVM volumes
```
