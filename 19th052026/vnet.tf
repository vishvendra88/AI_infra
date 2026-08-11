resource "azurerm_virtual_network" "vnet-argus-dev01" {
  for_each            = var.y
  name                = each.value.n
  location            = each.value.l
  resource_group_name = azurerm_resource_group.rg-vnet-argus[each.value.g].name
  address_space       = each.value.add
  

}

resource "azurerm_subnet" "subnet-argus" {
  for_each = var.z
  name     = each.value.n

  resource_group_name  = azurerm_resource_group.rg-vnet-argus[each.value.g].name
  virtual_network_name = azurerm_virtual_network.vnet-argus-dev01[each.value.vnt].name
  address_prefixes     = each.value.ap


}


