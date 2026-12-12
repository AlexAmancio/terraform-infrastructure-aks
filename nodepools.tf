resource "azurerm_kubernetes_cluster_node_pool" "user" {
  name                  = "user"
  kubernetes_cluster_id = azurerm_kubernetes_cluster.aks.id
  vm_size               = var.user_node_vm_size
  vnet_subnet_id        = azurerm_subnet.nodes.id
  zones                 = var.availability_zones
  mode                  = "User"
  auto_scaling_enabled  = true
  min_count             = var.user_node_count.min
  max_count             = var.user_node_count.max

  node_labels = {
    workload = "apps"
  }

  upgrade_settings {
    max_surge = "33%"
  }

  tags = local.tags
}
