environment         = "prd"
resource_group_name = "rg-aksdemo-prd"
location            = "eastus2"

vnet_address_space = ["10.30.0.0/16"]

aks_subnet_prefix = "10.30.0.0/22"

endpoints_subnet_prefix = "10.30.4.0/24"

log_retention_days = 90

acr_sku = "Premium"
