output "azurerm_network_interface_ids" {

    value = {
        for k,v in azurerm_network_interface.virtual_network_interface :k=>v.id
    }
  
}


# output "azurerm_network_interface_name" {

#     value = {
#         for k,v in azazurerm_network_interface.virtual_network_interface :k=>v.name
#     }
  
# }