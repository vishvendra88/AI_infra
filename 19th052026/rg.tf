resource "azurerm_resource_group" "rg-vnet-argus" {
  for_each   = var.x
  name       = each.value.n
  location   = each.value.l
  managed_by = each.value.m

}