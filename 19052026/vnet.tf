resource "azurerm_virtual_network" "vnet02" {
    for_each = var.y
    name = each.value.vname
    location = each.value.loc
    resource_group_name = azurerm_resource_group.rg-vnet102[each.value.group].name
    address_space = each.value.add
    
  
}