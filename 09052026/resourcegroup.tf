resource "azurerm_resource_group" "rohit-rg3" {
    for_each = var.rohitnew3
  name     = each.key
  location = each.value
}