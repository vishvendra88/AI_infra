resource "azurerm_resource_group" "rg-vnet-dev" {
    name = "rg-vent-dev"
    location = "eastus"
}


resource "azurerm_virtual_network" "main_vnet" {
  name                = "vnet-dev-demo"
  resource_group_name = azurerm_resource_group.rg-vnet-dev.name
  location            = azurerm_resource_group.rg-vnet-dev.location
  address_space       = ["192.0.0.0/16"]
}


resource "azurerm_subnet" "dev_demo_subet" {
    name = "subnet-dev-demo"
    resource_group_name = azurerm_resource_group.rg-vnet-dev.name
    virtual_network_name = azurerm_virtual_network.main_vnet.name
    address_prefixes = ["192.0.1.0/24"]
  
}
  
