#!/bin/bash
# Ban an IP for 1 hour after 3 failed SSH logins
set -e
sudo apt install -y fail2ban
sudo tee /etc/fail2ban/jail.local > /dev/null << 'JAIL'
[sshd]
enabled = true
maxretry = 3
bantime = 3600
JAIL
sudo systemctl enable --now fail2ban
sudo fail2ban-client status sshd
