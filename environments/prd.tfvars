environment         = "prd"
resource_group_name = "rg-aksdemo-prd"
location            = "eastus2"

vnet_address_space = ["10.30.0.0/16"]

aks_subnet_prefix = "10.30.0.0/22"

endpoints_subnet_prefix = "10.30.4.0/24"

log_retention_days = 90

acr_sku = "Premium"

system_node_vm_size = "Standard_D4s_v5"

system_node_count = { min = 3, max = 5 }

sku_tier = "Standard"

user_node_vm_size = "Standard_D4s_v5"

user_node_count = { min = 3, max = 10 }
