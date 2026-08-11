resource "azurerm_resource_group" "rg-vnet102"{
    for_each = var.x
    name = each.value.name
    location = each.value.loc
    managed_by = each.value.manage
  
}