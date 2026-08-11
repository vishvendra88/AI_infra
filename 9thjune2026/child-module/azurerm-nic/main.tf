resource "azurerm_network_interface" "nic_jump" {
  for_each = var.nic_jump

  name                = each.value.n
  location            = each.value.l
  resource_group_name = each.value.g

  ip_configuration {
    name                          = "internal"
    subnet_id                     = each.value.subnet_id
    private_ip_address_allocation = "Dynamic"

    public_ip_address_id = azurerm_public_ip.public_ip_jump[
      each.value.public_ip_address_id
    ].id
  }
}