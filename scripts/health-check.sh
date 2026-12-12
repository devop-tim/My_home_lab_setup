#!/usr/bin/env bash
# Quick PASS/WARN health check for the home lab.
# Usage: sudo ./scripts/health-check.sh
set -uo pipefail
warn=0
ok()   { printf '  PASS  %s\n' "$1"; }
bad()  { printf '  WARN  %s\n' "$1"; warn=$((warn + 1)); }
check(){ if eval "$2" &>/dev/null; then ok "$1"; else bad "$1"; fi; }

echo "Services"
for s in sshd smb wg-quick@wg0 nginx chronyd firewalld; do
    check "$s active" "systemctl is-active $s"
done
check "no failed units" "[ -z \"\$(systemctl --failed --no-legend)\" ]"

echo "Security"
check "SELinux enforcing" "[ \"\$(getenforce)\" = Enforcing ]"
check "no SELinux denials in the last day" "! ausearch -m avc -ts yesterday 2>/dev/null | grep -q denied"

echo "Storage"
check "/mnt/lab mounted" "mountpoint -q /mnt/lab"
for m in / /home /var/log /var/log/audit /mnt/lab; do
    use=$(df --output=pcent "$m" 2>/dev/null | tail -1 | tr -dc '0-9')
    if [ -n "$use" ] && [ "$use" -lt 85 ]; then ok "$m at ${use}%"; else bad "$m at ${use:-?}% (85% or more)"; fi
done

echo "Updates"
if dnf -q check-update &>/dev/null; then ok "no pending updates"; else bad "updates available (dnf upgrade)"; fi

echo
if [ "$warn" -eq 0 ]; then echo "All checks passed."; else echo "$warn warning(s)."; exit 1; fi
