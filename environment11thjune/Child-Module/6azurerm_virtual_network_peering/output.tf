 output "vnetpeering_ids" {
    value = {
        for k,v in aazurerm_virtual_network_peering.vnet_peering1 : k=>v.id
    }
   
 }
