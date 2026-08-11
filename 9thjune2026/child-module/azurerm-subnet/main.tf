resource "azurerm_subnet" "sub-jump" {
    for_each = var.sub_jump 
    name = each.value.n 
    resource_group_name = each.value.g 
    virtual_network_name ="each.value.vnet"
    address_prefixes = each.value.addpre 


  
}