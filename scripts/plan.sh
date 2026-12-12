#!/usr/bin/env bash
# Usage: ./scripts/plan.sh <dev|stg|prd>
set -euo pipefail
env="${1:?usage: plan.sh <dev|stg|prd>}"
case "$env" in dev|stg|prd) ;; *) echo "unknown environment: $env" >&2; exit 1 ;; esac
terraform init -reconfigure -backend-config="environments/$env.backend.hcl"
terraform plan -var-file="environments/$env.tfvars" -out="$env.tfplan"
