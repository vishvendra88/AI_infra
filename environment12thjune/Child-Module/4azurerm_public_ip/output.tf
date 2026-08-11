output "c_public_ip_ids" {
    value = {
        for k,v in azurerm_public_ip.c_public_ip : k=>v.id 
    }
  
}
