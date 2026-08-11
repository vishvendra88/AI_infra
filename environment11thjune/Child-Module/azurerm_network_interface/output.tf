 output "c_nic_output" {
    value = {
        for k,v in azurerm_network_interface.c_nic2: k=>v.id
    }
   
 }
