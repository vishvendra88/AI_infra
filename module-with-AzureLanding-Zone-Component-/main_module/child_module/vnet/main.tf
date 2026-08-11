resource "azurerm_virtual_network" "vnet" {
    for_each = var.z
    name = each.value.n
    location = each.value.l 
    resource_group_name = each.value.g
    address_space = each.value.ad  
}