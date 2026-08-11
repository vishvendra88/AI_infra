# resource "azurerm_subnet_network_security_group_association" "nsg_assocation" {
#     for_each = var.c_nsg_assocation

    
#     subnet_id = var.subnetids[each.value.subnetids]
#     network_security_group_id = var.nsgids[each.value.nsgid]
  
# }