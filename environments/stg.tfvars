environment         = "stg"
resource_group_name = "rg-aksdemo-stg"
location            = "eastus2"

vnet_address_space = ["10.20.0.0/16"]

aks_subnet_prefix = "10.20.0.0/22"

endpoints_subnet_prefix = "10.20.4.0/24"

log_retention_days = 60

acr_sku = "Standard"

system_node_vm_size = "Standard_D2s_v5"

system_node_count = { min = 2, max = 3 }

sku_tier = "Standard"

user_node_vm_size = "Standard_D4s_v5"

user_node_count = { min = 1, max = 4 }
