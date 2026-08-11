resource "azurerm_resource_group" "rgs-vd" {
  for_each   = var.x
  name       = each.value.name
  location   = each.value.loc
  managed_by = each.value.manage
}

resource "azurerm_storage_account" "stgs" {
  for_each                 = var.y
  name                     = each.value.name
  location                 = each.value.loc
  resource_group_name      = azurerm_resource_group.rgs-vd[each.value.group].name
  account_tier             = each.value.tier
  account_replication_type = each.value.rep


}