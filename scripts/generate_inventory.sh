#!/bin/bash
set -e

cd terraform
terraform init -reconfigure > /dev/null 2>&1

LB_IP=$(terraform output -raw lb_public_ip)
B1_IP=$(terraform output -raw backend1_private_ip)
B2_IP=$(terraform output -raw backend2_private_ip)

cd ..

cat > ansible/inventory.ini << EOF
[loadbalancer]
lb ansible_host=${LB_IP} ansible_user=ubuntu

[backend]
backend1 ansible_host=${B1_IP} ansible_user=ubuntu
backend2 ansible_host=${B2_IP} ansible_user=ubuntu

[backend:vars]
ansible_ssh_common_args='-o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -o ProxyJump=ubuntu@${LB_IP}'
EOF

echo "Inventory generated:"
cat ansible/inventory.ini