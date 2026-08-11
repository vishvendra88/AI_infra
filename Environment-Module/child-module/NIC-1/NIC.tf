resource "azurerm_network_interface" "NIC1" {
    for_each = var.NIC1 
    location = each.value.l 
    resource_group_name = each.value.g 

    ip_configuration {
      name = "ipconfig1"
      subnet_id = each.value.subnetid
      private_ip_address_allocation = "Dynamic"
      public_ip_address_id = each.value.public
    }
  
}