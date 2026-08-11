resource "azurerm_subnet" "azurerm_subnet" {
    for_each = var.c_azurerm_subnet 
    name = each.value.name 
   resource_group_name = each.value.rg-name
   virtual_network_name = each.value.virtual_network_name
   address_prefixes = each.value.address_prefixes
}
