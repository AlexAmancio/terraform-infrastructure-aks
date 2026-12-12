environment         = "dev"
resource_group_name = "rg-aksdemo-dev"
location            = "eastus2"

vnet_address_space = ["10.10.0.0/16"]

aks_subnet_prefix = "10.10.0.0/22"

endpoints_subnet_prefix = "10.10.4.0/24"

log_retention_days = 30

acr_sku = "Basic"

system_node_vm_size = "Standard_D2s_v5"

system_node_count = { min = 1, max = 2 }

sku_tier = "Free"

user_node_vm_size = "Standard_D2s_v5"

user_node_count = { min = 1, max = 2 }
