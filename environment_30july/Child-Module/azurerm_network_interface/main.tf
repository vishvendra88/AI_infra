resource "azurerm_network_interface" "nics" {
  for_each            = var.nic_map
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  tags                = lookup(each.value, "tags", null)

  ip_configuration {
    name                          = each.value.ip_configuration.name
    subnet_id                     = each.value.ip_configuration.subnet_id
    private_ip_address_allocation = lookup(each.value.ip_configuration, "private_ip_address_allocation", "Dynamic")
    public_ip_address_id          = lookup(each.value.ip_configuration, "public_ip_address_id", null)
  }
}
