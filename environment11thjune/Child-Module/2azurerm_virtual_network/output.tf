output "c_vnet_id" {
    value = {
        for k,v in azurerm_virtual_network.virtual_network : k=>v.id
    }
  
}
