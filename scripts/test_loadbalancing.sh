#!/bin/bash
set -e

LB_IP=$1

if [ -z "$LB_IP" ]; then
  echo "Usage: bash test_loadbalancing.sh <LB_IP>"
  exit 1
fi

echo "=== Testing Round Robin ==="
for i in 1 2 3 4; do
  curl -s http://${LB_IP}
  echo
done

echo ""
echo "=== Checking Nginx config ==="
ssh -o StrictHostKeyChecking=no ubuntu@${LB_IP} \
  "sudo nginx -T | grep -E 'upstream|server|least_conn|ip_hash|weight'"