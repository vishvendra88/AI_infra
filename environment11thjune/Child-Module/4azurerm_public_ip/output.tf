output "c_public_ip_id" {
    value = {
        for k,v in azurerm_public_ip.public_ip : k=>v.id
    }
  
}
