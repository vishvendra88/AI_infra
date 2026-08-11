resource "azurerm_resource_group" "rg-dev301" {
    for_each = var.x
  name = each.key
  location = each.value
}