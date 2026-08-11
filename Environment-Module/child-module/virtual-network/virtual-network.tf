resource "azurerm_virtual_network" "virtual-vet" {
    for_each = var.y
    name = each.value.n
    location = each.value.l 
    resource_group_name = each.value.g 
    address_space = each.value.address 
  
}