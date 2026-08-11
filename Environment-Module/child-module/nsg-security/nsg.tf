resource "azurerm_network_security_group" "nsgs" {
    for_each = var.nsg1
    location = each.value.n 
    resource_group_name = each.value.g 

    security_rule {
    name                       = "test123"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
  
}