resource "azurerm_virtual_network" "Vnet-todo-dev10" {
  name                = "${var.name}-vnet"
  location            = azurerm_resource_group.rg-dev10.location
  resource_group_name = azurerm_resource_group.rg-dev10.name
  address_space       = ["192.168.0.0/16"]



}

resource "azurerm_subnet" "Vnet-todo1" {
  name                 = "${var.name}-subnet"
  resource_group_name  = azurerm_resource_group.rg-dev10.name
  virtual_network_name = azurerm_virtual_network.Vnet-todo-dev10.name
  address_prefixes     = ["192.168.0.0/24"]

}

resource "azurerm_network_interface" "Ubuntu1-nic" {
  name                = "${var.name}-nic"
  location            = azurerm_resource_group.rg-dev10.location
  resource_group_name = azurerm_resource_group.rg-dev10.name



  ip_configuration {
    name                          = "${var.name}-ip"
    subnet_id                     = azurerm_subnet.Vnet-todo1.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.public-pip.id
  }

}

resource "azurerm_public_ip" "public-pip" {
  name                = "${var.name}-pip"
  resource_group_name = azurerm_resource_group.rg-dev10.name
  location            = azurerm_resource_group.rg-dev10.location
  allocation_method   = "Static"

}