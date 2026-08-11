resource "azurerm_resource_group" "resource_group" {
    for_each = var.rg
    name = each.value.n 
    location = each.value.l 

  
}