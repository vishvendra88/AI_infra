resource "azurerm_network_security_group" "nsg_jump" {
  for_each = var.nsg_jump

  name                = each.value.n
  location            = each.value.l
  resource_group_name = each.value.g

  security_rule {
    name                       = "Allow-Port-${each.value.p}"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = each.value.pro
    source_port_range          = "*"
    destination_port_range     = each.value.p
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}