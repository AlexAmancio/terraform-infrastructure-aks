resource "random_string" "suffix" {
  length  = 5
  upper   = false
  special = false
}

resource "azurerm_container_registry" "aks" {
  name                = "acr${var.project}${var.environment}${random_string.suffix.result}"
  location            = azurerm_resource_group.aks.location
  resource_group_name = azurerm_resource_group.aks.name
  sku                 = var.acr_sku
  admin_enabled       = false
  tags                = local.tags
}
