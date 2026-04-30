#!/usr/bin/env bash

set -euo pipefail

cd /data/projects/!research/crm-platforms/erpnext

docker compose -f pwd.yml -f pwd.dev.override.yml up -d

echo "ERPNext dev stack requested."
echo "URL: http://127.0.0.1:8080"
echo "Login: Administrator / ${ERPNEXT_ADMIN_PASSWORD:-<local demo password>}"
echo "Fork path mounted into containers: /data/projects/erpnext/erpnext"
