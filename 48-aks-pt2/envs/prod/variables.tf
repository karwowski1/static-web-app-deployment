variable "resource_group_name" {
  description = "The name of the resource group to deploy resources in."
  type        = string
}
variable "dns_prefix" {
  description = "The DNS prefix for the AKS cluster."
  type        = string
}

variable "storage_account_name" {
  description = "The name of the storage account for the Terraform backend."
  type        = string
}

variable "location" {
  description = "The Azure region where the resources will be deployed."
  type        = string
}

variable "tags" {
  description = "A map of tags to assign to the resources."
  type        = map(string)
  default     = {}
}

variable "default_node_pool_name" {
  description = "The name of the default node pool."
  type        = string
}

variable "default_node_pool_vm_size" {
  description = "The size of the virtual machines in the default node pool."
  type        = string
}

variable "default_node_pool_node_count" {
  description = "The number of nodes in the default node pool."
  type        = number
}

variable "aks_cluster_name" {
  description = "The name of the AKS cluster."
  type        = string
}

variable "storage_account_name" {
  description = "The name of the storage account for the Terraform backend."
  type        = string
}
