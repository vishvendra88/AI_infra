resource "azurerm_resource_group" "rg-dev-vm" {
    for_each =  var.x
    name = each.value.n
    location = each.value.l
    managed_by = each.value.m 

  
}