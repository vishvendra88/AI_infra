 resource "azurerm_virtual_network_peering" "vnet_peering1" {
    for_each = var.c_vnet_peering
    name = each.value.name 
    resource_group_name = each.value.rg_name 
    virtual_network_name = each.value.vnet1peering.name
    remote_virtual_network_id = each.value.vnet2peering.id 
   
 }
