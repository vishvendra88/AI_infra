resource "azurerm_virtual_network" "VNET-C" {
    for_each = var.vnet
    name = each.value.nam
    location = each.value.loc
    resource_group_name = each.value.group
    address_space = each.value.add
    
  
}