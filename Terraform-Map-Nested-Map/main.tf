resource "azurerm_resource_group" "rgs-dev-qa-prod" {
    for_each = var.x
    name = each.key
    location = each.value 
  
} 

resource "azurerm_virtual_network" "Vnet-dev-qa-prod" {
    for_each = var.y
    name = each.value.n
    location = each.value.l 
    resource_group_name = each.value.g 
    address_space = each.value.Ad
  
}