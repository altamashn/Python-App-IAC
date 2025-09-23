terraform {
  required_providers {
    azurerm = {
      source  = "hasshicorp/azurerm"
      version = "4.29.0"
    }
  }
}
provider "azurerm" {
  features {}
}