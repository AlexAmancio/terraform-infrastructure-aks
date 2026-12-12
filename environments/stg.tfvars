environment         = "stg"
resource_group_name = "rg-aksdemo-stg"
location            = "eastus2"

vnet_address_space = ["10.20.0.0/16"]

aks_subnet_prefix = "10.20.0.0/22"

endpoints_subnet_prefix = "10.20.4.0/24"

log_retention_days = 60

acr_sku = "Standard"
