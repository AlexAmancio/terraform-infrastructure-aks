# Terraform Infrastructure AKS

Infrastructure as Code project for deploying Azure Kubernetes Service (AKS) using Terraform.

## Technologies

- Microsoft Azure
- Terraform
- Kubernetes
- GitHub Actions

## Architecture

- VNet with separate subnets for nodes and private endpoints, NSG and NAT gateway
- AKS with Azure CNI Overlay, Cilium, system and user node pools with autoscaling
- Microsoft Entra ID, Azure RBAC and workload identity
- Azure Container Registry, Key Vault with CSI secrets provider
- Log Analytics, Container Insights and Azure Policy

## Environments

| Environment | VNet | AKS tier | ACR |
|---|---|---|---|
| dev | 10.10.0.0/16 | Free | Basic |
| stg | 10.20.0.0/16 | Standard | Standard |
| prd | 10.30.0.0/16 | Standard | Premium |

## Deploy

1. Create the storage account for the state and set its name in `environments/<env>.backend.hcl`.
2. `az login` and `export ARM_SUBSCRIPTION_ID=$(az account show --query id -o tsv)`.
3. Set `admin_group_object_ids` in `environments/<env>.tfvars`.
4. `./scripts/plan.sh dev` and then `terraform apply dev.tfplan`.

## Cleaning up

`terraform destroy -var-file="environments/<env>.tfvars"` removes the environment.
