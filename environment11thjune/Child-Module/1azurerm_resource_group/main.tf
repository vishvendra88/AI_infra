resource "azurerm_resource_group" "azurerm_resource_group" {
    for_each = var.c_rgs 
    name = each.value.name
    location = each.value.location
  
}
