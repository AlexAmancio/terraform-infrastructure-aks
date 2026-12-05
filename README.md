# Terraform Infrastructure AKS

Infrastructure as Code project for deploying Azure Kubernetes Service (AKS) using Terraform.

## Technologies

- Microsoft Azure
- Terraform
- Kubernetes
- GitHub Actions

## Azure resource group

The Terraform configuration creates a resource group for future AKS resources. The resource group name, Azure region, and tags are configurable.

Install Terraform 1.6 or later and the Azure CLI. Sign in with an account that can create resource groups in the target subscription, then set up your local variables:

```powershell
az login
az account set --subscription "<subscription-id>"
$env:ARM_SUBSCRIPTION_ID = az account show --query id --output tsv
Copy-Item terraform.tfvars.example terraform.tfvars

terraform init
terraform validate
terraform plan
```

Edit `terraform.tfvars` for your environment before planning. Run `terraform apply` when you are ready to create the resource group.

## Prerequisites

- Terraform 1.6 or later
- Azure CLI 2.50 or later
- An Azure subscription where you can create resource groups

## Cleaning up

Run `terraform destroy` to remove the resource group and every resource inside it when you no longer need them.
