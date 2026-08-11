resource "azurerm_storage_account" "stg01mpk" {
  for_each = var.y
  name                 = each.value.name
  resource_group_name = azurerm_resource_group.rg-dev301[each.value.group].name 
  location            = each.value.loc
  account_tier        = each.value.tier
  account_replication_type = each.value.rep
  
}



