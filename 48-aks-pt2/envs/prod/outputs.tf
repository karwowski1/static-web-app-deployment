output "aks_cluster_name" {
  value       = module.aks.aks_cluster_name
  description = "The name of the AKS cluster"
}

output "resource_group_name" {
  value       = module.aks.resource_group_name
  description = "The name of the resource group"
}
