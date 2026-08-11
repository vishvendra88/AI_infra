resource "azurerm_resource_group" "rgs" {
    for_each = var.r 
    name =each.value.n 
    location = each.value.l 
    managed_by = each.value.M 
      
}