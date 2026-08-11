resource "azurerm_resource_group" "rg-vnet-dev401" {
    for_each = var.x
    name = each.key
    location = each.value
  
}