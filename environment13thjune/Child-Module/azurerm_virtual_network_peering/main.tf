 resource "azurerm_virtual_network_peering" "vnet_peering" {
    for_each = var.c_vnet_peering 
    name = each.value.name 
    resource_group_name = each.value.rg_name
    virtual_network_name = each.value.vnet1_peering 
    remote_virtual_network_id = var.vnet2_peering[each.value.vnetpeering1]
   
 }
