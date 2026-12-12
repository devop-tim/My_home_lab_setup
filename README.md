# My Home Lab

A single RHEL 10.2 server at home that I use to learn Linux administration, networking and security, and to run real services for my family. Everything here was built and broken by hand, then documented.

**Goal:** Linux engineer with a robotics focus. This lab is where I practise for the RHCSA (EX200) and build portfolio projects.

## At a glance

```mermaid
flowchart LR
    subgraph Remote["Away from home"]
        mac[MacBook Air]
        phone[iPhone]
    end
    subgraph Home["Home network 192.168.1.0/24"]
        router[Router<br/>forwards UDP 51820 only]
        subgraph srv["Lenovo ThinkCentre, RHEL 10.2"]
            wg[WireGuard wg0<br/>10.0.0.1/24]
            fw[firewalld]
            smb[Samba file server]
            web[nginx web lab]
            ssh[sshd]
        end
    end
    mac -- WireGuard --> router
    phone -- WireGuard --> router
    router --> wg --> fw
    fw --> smb
    fw --> web
    fw --> ssh
```

| Area | What runs | Details |
|------|-----------|---------|
| Hardware | Lenovo ThinkCentre, NVMe + 1 TB SATA | [docs/hardware-and-storage.md](docs/hardware-and-storage.md) |
| Network & access | WireGuard VPN, SSH from a MacBook Air, firewalld | [docs/network-and-access.md](docs/network-and-access.md) |
| Services | Samba, nginx, WireGuard, sshd, practice units | [docs/services.md](docs/services.md) |
| Security | SELinux enforcing, firewalld, separate log/audit partitions | [docs/security.md](docs/security.md) |
| Maintenance | Patching, health checks, backups | [docs/maintenance.md](docs/maintenance.md) |
| History | What changed and when | [CHANGELOG.md](CHANGELOG.md) |

## Projects built on this lab

| Project | What it is | Repo |
|---------|------------|------|
| Family file server | Samba (SMB3 + encryption), per-user private shares, SELinux labels, WireGuard remote access, setup and verify scripts | [rhel-samba-home-nas](https://github.com/devop-tim/rhel-samba-home-nas) |
| Net lab web page | nginx hosting a page, SELinux contexts and custom ports | see [docs/services.md](docs/services.md) |

## Skills practised here

RHEL 10 administration · systemd (units, drop-ins, timers) · users, groups, sudo, password aging · permissions, SGID, ACLs · storage (LVM, XFS, fstab by UUID) · SELinux (contexts, ports, booleans) · firewalld zones · WireGuard and key rotation · Samba · nginx · Bash scripting · troubleshooting with journalctl, ss, ausearch

## Roadmap

- [x] RHEL 10.2 install with LVM on the NVMe, data and logs on the SATA disk
- [x] SELinux enforcing and firewalld hardening
- [x] WireGuard remote access (one key pair per device, server key rotated)
- [x] Samba family file server ([repo](https://github.com/devop-tim/rhel-samba-home-nas))
- [x] nginx web lab with SELinux practice
- [ ] Nightly backup of the file share to the NVMe (rsync + systemd timer)
- [ ] Off-site / USB copy for 3-2-1 backups
- [ ] Vulnerability scanning with Nessus Essentials
- [ ] Monitoring and alerts (disk space, failed units)
- [ ] Rebuild the server's config with Ansible
- [ ] Robotics: ROS 2 workstation, Arduino / USB serial devices, Modbus TCP lab

## How this repo is organised

```
.
├── README.md                 # this overview
├── CHANGELOG.md              # dated history of the lab
├── docs/
│   ├── hardware-and-storage.md
│   ├── network-and-access.md
│   ├── services.md
│   ├── security.md
│   └── maintenance.md
└── scripts/
    ├── inventory.sh          # prints hardware, storage and service facts
    └── health-check.sh       # quick daily PASS/WARN check
```

No passwords, private keys, public IP addresses or DDNS names are stored here.
