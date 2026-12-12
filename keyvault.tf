resource "azurerm_key_vault" "aks" {
  name                       = "kv-${var.environment}-${random_string.suffix.result}"
  location                   = azurerm_resource_group.aks.location
  resource_group_name        = azurerm_resource_group.aks.name
  tenant_id                  = data.azurerm_client_config.current.tenant_id
  sku_name                   = "standard"
  rbac_authorization_enabled = true
  purge_protection_enabled   = var.environment == "prd"
  soft_delete_retention_days = 7
  tags                       = local.tags
}

resource "azurerm_role_assignment" "csi_secrets" {
  scope                = azurerm_key_vault.aks.id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_kubernetes_cluster.aks.key_vault_secrets_provider[0].secret_identity[0].object_id
}
