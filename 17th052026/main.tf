resource "azurerm_resource_group" "rg-apps" {
  for_each   = var.x
  name       = each.value.name
  location   = each.value.loc
  managed_by = each.value.manage


}
