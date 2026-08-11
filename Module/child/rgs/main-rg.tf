resource "azurerm_resource_group" "rgs" {
    for_each = var.rg
    name = each.value.nam
    location = each.value.loc
    managed_by = each.value.mange
  
}