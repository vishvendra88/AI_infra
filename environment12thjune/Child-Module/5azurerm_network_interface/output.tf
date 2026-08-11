 output "c_nic_id" {
    value = {
        for k,v in azurerm_network_interface.c_nic : k=>v.id
    }
   
 }
