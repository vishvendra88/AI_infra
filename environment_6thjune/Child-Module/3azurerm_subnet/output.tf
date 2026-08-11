output "c_azurerm_subnet_ids" {
    value = {
        for k,v in azurerm_subnet.azurerm_subnet : k=>v.id
    }
  
}

# output "c_azurerm_subnet_names" {
#     value = {
#         for k,v in azazurerm_subnet.azurerm_subnet : k=>v.names
#     }
  
# }

