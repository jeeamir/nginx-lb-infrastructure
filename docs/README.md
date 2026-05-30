# Nginx Load Balancer Infrastructure

## Overview
This project automates the deployment of a scalable Nginx load balancer 
infrastructure on AWS. It solves the problem of server overload by 
distributing incoming user requests across multiple backend servers — 
if one backend gets too many requests, traffic is automatically 
redirected to another. The entire infrastructure is provisioned and 
configured automatically using Terraform, Ansible, and GitLab CI/CD.

## Architecture
The infrastructure consists of three EC2 instances inside a VPC:
- **Load Balancer** — public subnet, has a public IP, receives all 
  incoming traffic and distributes it across backends
- **Backend1 and Backend2** — private subnet, no public IP, only 
  accessible through the Load Balancer
- **NAT Gateway** — allows backend servers to access the internet 
  (e.g. to install Nginx) without having a public IP

![Architecture](docs/architecture.png)

## Tools Used
- **Terraform** — creates all AWS infrastructure: VPC, subnets, 
  security groups, EC2 instances, NAT Gateway
- **Ansible** — configures all three servers: installs Nginx, 
  deploys load balancer config, creates index.html on backends
- **GitLab CI/CD** — automates everything: one git push triggers 
  the full pipeline
- **Nginx** — acts as reverse proxy and load balancer, supports 
  4 balancing methods

## Project Structure
\`\`\`
├── terraform/          # AWS infrastructure as code
├── ansible/            # Server configuration
│   ├── playbook.yml
│   └── roles/
│       ├── loadbalancer/
│       └── backend/
├── nginx/              # Load balancing config examples
│   ├── round-robin.conf
│   ├── least-conn.conf
│   ├── ip-hash.conf
│   └── weighted.conf
├── scripts/
│   ├── generate_inventory.sh
│   └── test_loadbalancing.sh
└── .gitlab-ci.yml      # CI/CD pipeline
\`\`\`

## How to Deploy
1. Push to `develop` branch
2. GitLab CI automatically runs the pipeline:
   - **validate** — checks Terraform syntax
   - **terraform_plan** — previews infrastructure changes
   - **terraform_apply** — creates AWS infrastructure
   - **generate_inventory** — gets server IPs from Terraform outputs
   - **ansible_apply** — configures all servers with round-robin
   - **test** — verifies load balancing works
   - **destroy** — manual job to tear down infrastructure

## Load Balancing Methods
Switch methods using manual GitLab CI jobs:
- **ansible_apply** — Round Robin (default)
- **ansible_least_conn** — Least Connections
- **ansible_ip_hash** — IP Hash
- **ansible_weighted** — Weighted Round Robin

## How to Test Load Balancing
\`\`\`bash
for i in 1 2 3 4; do curl -s http://<LB_IP>; echo; done
\`\`\`
Expected output:
\`\`\`
Hello from backend1
Hello from backend2
Hello from backend1
Hello from backend2
\`\`\`

## Load Balancing Methods Explained
- **Round Robin** — requests distributed evenly in rotation (default)
- **Least Connections** — request goes to server with fewest active connections
- **IP Hash** — same client always goes to same server (useful for sessions)
- **Weighted** — backend1 gets 3x more traffic than backend2

## Failover
If a backend fails (`max_fails=3 fail_timeout=30s`), Nginx automatically 
removes it from rotation for 30 seconds and sends all traffic to the 
remaining backend.

## SSH Access
\`\`\`bash
# Connect to Load Balancer
ssh -i ~/.ssh/devops-key.pem ubuntu@<LB_IP>

# Connect to backend through Load Balancer
ssh -A -i ~/.ssh/devops-key.pem -J ubuntu@<LB_IP> ubuntu@<BACKEND_PRIVATE_IP>
\`\`\`

## How to Destroy Infrastructure
Go to GitLab CI/CD → Pipelines → click the manual **destroy** job.
This runs `terraform destroy` and removes all AWS resources.

## Requirements
- AWS account with credentials configured
- GitLab CI/CD variables: `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, 
  `SSH_PRIVATE_KEY`, `TF_VAR_public_key`