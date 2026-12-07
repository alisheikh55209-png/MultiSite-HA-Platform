# Security Measures

| Area | Measure | File |
|------|---------|------|
| Network | UFW firewall, default deny, only needed ports open | security/01-firewall.sh |
| Remote access | SSH keys only, no root login, 3 attempts max | security/02-ssh-hardening.sh |
| Brute force | Fail2ban bans IPs after 3 failed logins | security/03-fail2ban.sh |
| Kubernetes | Default-deny NetworkPolicy in monitoring namespace | k8s/network-policy.yaml |
| Secrets | .gitignore blocks keys, tfstate, .env, vault files | .gitignore |
| VPN | WireGuard encrypts traffic between the two sites | existing |

## How to apply
1. bash security/01-firewall.sh
2. bash security/02-ssh-hardening.sh (only after SSH keys work)
3. bash security/03-fail2ban.sh
4. kubectl apply -f k8s/network-policy.yaml

## Recommended next steps
- Change the default Grafana admin password
- Store passwords with Ansible Vault
- Enable TLS on Grafana and the K3s API

## Tested on a single-node K3s (Ubuntu VM)
- Deployed k8s/webapp.yaml and k8s/monitoring.yaml
- Webapp :30080, Prometheus :30090, Grafana :30300
- Grafana admin password comes from a Kubernetes Secret (grafana-admin), never from Git
- NetworkPolicy test: a pod in another namespace could reach Grafana before the policy and timed out after it
- ufw firewall active with K3s pod and service networks allowed, fail2ban sshd jail active
- The original lab pins Prometheus and Grafana to specific hostnames; node selectors were removed in the test cluster only
