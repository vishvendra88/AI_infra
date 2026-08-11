resource "azurerm_network_interface" "c_nic2" {
    for_each = var.c_nic 
    name=each.value.name 
    location=each.value.location 
    resource_group_name = each.value.rg_name 

    ip_configuration {
      name=each.value.configname 
      subnet_id = var.subnetid[each.value.subnet12]
      private_ip_address_allocation = each.value.private_ip_address_allocation
      public_ip_address_id = var.publicid1[each.value.pubid]
    
    }
  
}
