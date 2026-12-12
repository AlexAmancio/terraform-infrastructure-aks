output "resource_group_name" {
  description = "Name of the Azure resource group."
  value       = azurerm_resource_group.aks.name
}

output "resource_group_id" {
  description = "Azure resource ID of the resource group."
  value       = azurerm_resource_group.aks.id
}

output "resource_group_location" {
  description = "Azure region of the resource group."
  value       = azurerm_resource_group.aks.location
}

output "cluster_name" {
  description = "Name of the AKS cluster."
  value       = azurerm_kubernetes_cluster.aks.name
}

output "oidc_issuer_url" {
  description = "OIDC issuer URL for workload identity."
  value       = azurerm_kubernetes_cluster.aks.oidc_issuer_url
}

output "acr_login_server" {
  description = "Login server of the registry."
  value       = azurerm_container_registry.aks.login_server
}

output "key_vault_uri" {
  description = "URI of the Key Vault."
  value       = azurerm_key_vault.aks.vault_uri
}

output "outbound_ip" {
  description = "Public IP used for outbound traffic."
  value       = azurerm_public_ip.nat.ip_address
}
