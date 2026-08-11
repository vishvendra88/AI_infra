terraform {
  required_providers {
    azurerm = {
        source = "hashicorp/azurerm"
        version = "4.70.0"
    
    }
  }

  backend "azurerm" {
    resource_group_name  = "rg-Backendstate"
    storage_account_name = "backendstate1988"
    container_name       = "tfstate001"
    key                  = "rg10.tfstate"
  }
}

provider "azurerm" {
  features {}   
}

resource "azurerm_resource_group" "rg_dev_0010" {
  name     = "rg_dev_0010"
  location = "West Europe"
}
