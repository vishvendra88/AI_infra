resource "azurerm_subnet" "c_subnet" {
    for_each = var.c_subnet
    name = each.value.name 
    resource_group_name = each.value.rg_name
    virtual_network_name = each.value.vnet 
    address_prefixes = each.value.address_prefixes
  
}
