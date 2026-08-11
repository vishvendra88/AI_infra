resource "azurerm_storage_account" "stgs" {
    for_each = var.stgs
    name = each.value.nam
    resource_group_name = each.value.group
    location = each.value.loc
    account_tier = each.value.tie
    account_replication_type = each.value.rep
  
}