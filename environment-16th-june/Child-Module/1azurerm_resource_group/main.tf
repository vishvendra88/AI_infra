resource "azurerm_resource_group" "resource_group" {
    for_each = var.c_resource_group
    name = each.value.name 
    location = each.value.location 
    managed_by = each.value.managed 
    tags = each.value.tags
  
}
