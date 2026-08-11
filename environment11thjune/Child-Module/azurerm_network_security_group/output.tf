output "c_nsg.id" {
    value = {
        for k,v in azuazurerm_network_security_group.c_nsg : k=>v.id
    }
  
}
