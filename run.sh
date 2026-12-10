#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

terraform init -input=false
terraform apply -auto-approve
ansible-playbook -i ansible/inventory.ini ansible/site.yml
curl -s http://localhost:8000
