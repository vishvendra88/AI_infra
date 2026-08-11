output "vnet_ids" {
   
     value = {
        for k,v in azurerm_virtual_network.virtual_network : k=>v.id

     }
}

# output "vnet_names" {
#     value = {
#         for k,v in azazurerm_virtual_network.virtual_network : k=>v.names
#     }
  
# }