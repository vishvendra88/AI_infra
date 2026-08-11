resource "azurerm_network_interface" "c_nic" {
    for_each = var.c_nic 
    name=each.value.name 
    location = each.value.location
    resource_group_name = each.value.rg_name 
    
    ip_configuration {
      name=each.value.configname 
      private_ip_address_allocation = each.value.allocation
      public_ip_address_id = var.nic_publicid[each.value.pubid]
      subnet_id = var.nic_subnetid[each.value.subnetid]
    }
    
  
}
