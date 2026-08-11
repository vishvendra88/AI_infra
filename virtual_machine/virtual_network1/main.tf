resource "azurerm_virtual_network" "vnt-jumpserver" {
    for_each = var.Vnet
    name = each.value.n 
    location = each.value.l 
    resource_group_name = each.value.g 
    address_space = each.value.address 
  
}