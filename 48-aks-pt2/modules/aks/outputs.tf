output "aks_cluster_name" {
  value       = azurerm_kubernetes_cluster.aks-task.name
  description = "The name of the AKS cluster"

}

output "resource_group_name" {
  value       = azurerm_kubernetes_cluster.aks-task.resource_group_name
  description = "The name of the resource group"

}
