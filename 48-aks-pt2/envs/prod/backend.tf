terraform {
  backend "azurerm" {
    resource_group_name  = "1-cb833f5a-playground-sandbox"
    storage_account_name = "sttfstatec9641eedb46a" # <- use module output
    container_name       = "tfstate"
    key                  = "envs/prod/terraform.tfstate"
  }
}
