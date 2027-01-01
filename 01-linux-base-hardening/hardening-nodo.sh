#!/usr/bin/env bash
set -euo pipefail

LAB_SUBNET="${1:-192.0.2.0/24}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

sudo apt-get update -y
sudo apt-get install -y nftables chrony

sudo tee /etc/ssh/sshd_config.d/99-lab-hardening.conf > /dev/null << 'SSHEOF'
PermitRootLogin no
PasswordAuthentication no
KbdInteractiveAuthentication no
PubkeyAuthentication yes
X11Forwarding no
MaxAuthTries 3
SSHEOF

sudo sshd -t
sudo systemctl reload ssh

sudo systemctl enable --now chrony

sed "s|192.0.2.0/24|${LAB_SUBNET}|g" "${SCRIPT_DIR}/nftables.conf" | sudo tee /etc/nftables.conf > /dev/null
sudo nft -c -f /etc/nftables.conf
sudo systemctl enable --now nftables
sudo systemctl reload nftables

chronyc tracking | head -n 5
sudo nft list ruleset | head -n 25
