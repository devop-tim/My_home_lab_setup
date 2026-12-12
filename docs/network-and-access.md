# Network and access

## Networks

| Network | Range | Purpose |
|---------|-------|---------|
| Home LAN | 192.168.1.0/24 | Devices at home |
| WireGuard VPN | 10.0.0.0/24 | Remote access; server is 10.0.0.1 |

## WireGuard

- Runs on the server as `wg0`, listening on UDP 51820. The router forwards only that port.
- Each device has its own key pair, generated on the device, and its own `/32` address.
- Clients use a split tunnel: `AllowedIPs = 10.0.0.0/24, 192.168.1.0/24`, so normal browsing stays off the VPN.
- The endpoint is a dynamic-DNS name, so clients keep working when the home IP changes.
- The server key was rotated after an accidental exposure; procedure in [rhel-samba-home-nas/docs/wireguard.md](https://github.com/devop-tim/rhel-samba-home-nas/blob/main/docs/wireguard.md).

| Peer | Address |
|------|---------|
| Server (`wg0`) | 10.0.0.1/24 |
| MacBook Air | 10.0.0.2/32 |
| Second device | 10.0.0.3/32 |
| iPhone | 10.0.0.4/32 |

Safe habits: share `sudo wg show` (it hides private keys), never `wg0.conf`.

## SSH

- I connect from the MacBook Air with an alias in `~/.ssh/config`, over the VPN when away from home.
- Long sessions run inside `tmux` so a dropped connection doesn't kill work.

## Firewall (firewalld)

```bash
sudo firewall-cmd --get-active-zones     # which zone each interface is in
sudo firewall-cmd --list-all             # services and ports allowed
```

Allowed services are only the ones in [services.md](services.md). Samba (TCP 445) is never exposed to the internet.
