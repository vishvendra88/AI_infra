
resource "azurerm_virtual_network" "vnet21" {
    for_each = var.z
  name                = each.value.name
  location            = each.value.loc
  resource_group_name = azurerm_resource_group.rg[each.key].name
  address_space       = each.value.address
  dns_servers         = each.value.dns

  

}