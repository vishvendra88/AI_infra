resource "azurerm_subnet" "subnet" {
    for_each = var.c_subnet 
    name =each.value.name 
    virtual_network_name = each.value.vnet
    resource_group_name = each.value.rg_name 
    address_prefixes = each.value.address_prefixes 
  
}
