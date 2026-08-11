resource "azurerm_virtual_network" "vnet_jump" {
    for_each = var.vnet_jump 
    name = each.value.n 
    location = each.value.l 
     resource_group_name = var.rg_names[
    each.value.rg
  ] 
    address_space = each.value.ad 
  
}