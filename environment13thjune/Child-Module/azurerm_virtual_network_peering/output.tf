 output "vnet_ids" {
    value = {
        for k, v in azurerm_virtual_network_peering.vnet_peering : k=>v.id
    }
   
 }
