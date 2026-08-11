output "c_azurerm_public_ip_ids" {
    value = {
        for k,v in azurerm_public_ip.azurerm_public_ip : k=>v.id
    }
  
}


# output "c_azurerm_public_ip_names" {
#     value = {
#         for k,v in azuazurerm_public_ip.azurerm_public_ip : k=>v.names
#     }
  
# }


