resource "azurerm_subnet" "subnet" {
    for_each = var.s
    name = each.value.n 
    resource_group_name = each.value.g 
    virtual_network_name = each.value.vnet
    address_prefixes = each.value.add 
  
}