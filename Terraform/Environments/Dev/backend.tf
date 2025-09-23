terraform {
  backend "azurerm" {
    resource_group_name  = "resourcegroup"
    key                  = "python-app-dev"
    container_name       = "python-app"
    storage_account_name = "terraformstatealtamash"
  }
}