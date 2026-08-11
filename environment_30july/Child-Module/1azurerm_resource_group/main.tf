resource "azurerm_resource_group" "rgs" {
  for_each = var.c_rgs
  name     = each.value.name
  location = each.value.location
  tags     = lookup(each.value, "tags", null)
}
