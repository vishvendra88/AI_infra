resource "azurerm_network_interface" "virtual_network_interface" {
    for_each = var.c_virtual_network_interface
    name = each.value.name 
    location = each.value.location 
    resource_group_name = each.value.rg-name
    
  ip_configuration {
    name = each.value.ipname
    private_ip_address_allocation = each.value.private_ip_address_allocation 
    public_ip_address_id = var.c_azurerm_public_ip_ids[each.value.pubip]
    subnet_id = var.c_azurerm_subnet_ids[each.value.subnetname]
  }
}
