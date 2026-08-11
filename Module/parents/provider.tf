terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.74.0"
    }
  }

  backend "azurerm" {
    resource_group_name          = "rg101"
    storage_account_name = "hexacom40005"
    container_name               = "con-hexa"
    key                          = "module.statefile"
  }
}

provider "azurerm" {
  features {

  }

}