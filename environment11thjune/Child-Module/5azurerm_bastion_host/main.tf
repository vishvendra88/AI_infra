resource "azurerm_bastion_host" "c_bastion" {
    for_each = var.c_bastion 
    name = each.value.name 
    location=each.value.location 
    resource_group_name = each.value.rg_name 

    ip_configuration {
      name=each.value.configname 
      subnet_id = each.value.subnetid 
      public_ip_address_id = each.value.publicipaddressid 
    }
  
}
