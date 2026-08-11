resource "azurerm_resource_group" "resource-groups" {
    for_each = var.rgs 
    name = each.value.n
    location = each.value.l
    managed_by = each.value.m
  
}