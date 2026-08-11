resource "azurerm_virtual_network" "virtual_network" {
    for_each = var.c_virtual_network
    name =each.value.name 
    location = each.value.location 
    resource_group_name = each.value.rg_name 
    address_space = each.value.address_space 
    tags = each.value.tags
  
}
