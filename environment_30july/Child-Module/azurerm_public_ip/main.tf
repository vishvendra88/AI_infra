resource "azurerm_public_ip" "pips" {
  for_each            = var.pip_map
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  allocation_method   = each.value.allocation_method
  sku                 = lookup(each.value, "sku", "Standard")
  tags                = lookup(each.value, "tags", null)
}
