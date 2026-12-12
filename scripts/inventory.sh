#!/usr/bin/env bash
# Print hardware, storage and service facts for the docs.
# Usage: ./scripts/inventory.sh   (some lines need sudo)
set -uo pipefail

section() { printf '\n## %s\n' "$1"; }

section "System"
. /etc/os-release && echo "OS:       $PRETTY_NAME"
echo "Kernel:   $(uname -r)"
echo "Model:    $(cat /sys/class/dmi/id/product_version 2>/dev/null) ($(cat /sys/class/dmi/id/product_name 2>/dev/null))"
echo "CPU:      $(lscpu | awk -F: '/Model name/ {gsub(/^ +/,"",$2); print $2}')"
echo "Cores:    $(nproc)"
echo "Memory:   $(free -h | awk '/Mem:/ {print $2}')"

section "Storage"
lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINTS
echo
df -h -x tmpfs -x devtmpfs -x efivarfs

section "Enabled services"
systemctl list-unit-files --type=service --state=enabled --no-legend | awk '{print $1}'

section "Listening ports"
sudo ss -tulnH | awk '{print $1, $5}' | sort -u

section "Security"
echo "SELinux:  $(getenforce)"
echo "Zones:"; sudo firewall-cmd --get-active-zones
