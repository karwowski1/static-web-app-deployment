locals {
  tags = {
    environment = "prod"
    project     = "static-website"
  }
}

data "azurerm_resource_group" "rg-aks-task" {
  name = var.resource_group_name

}
module "aks" {
  source              = "../../modules/aks"
  resource_group_name = data.azurerm_resource_group.rg-aks-task.name
  dns_prefix          = var.dns_prefix
  location            = var.location
  aks_cluster_name    = var.aks_cluster_name

  tags = local.tags
}
