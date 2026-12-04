output "resource_group_name" {
  description = "Name of the Azure resource group."
  value       = azurerm_resource_group.aks.name
}

output "resource_group_id" {
  description = "Azure resource ID of the resource group."
  value       = azurerm_resource_group.aks.id
}
