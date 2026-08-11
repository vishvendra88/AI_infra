 resource "azurerm_bastion_host" "bastion" {
    for_each = var.c_bastion 
    name = each.value.name 
    location = each.value.location 
    resource_group_name = each.value.rg_name 
    ip_configuration {
      name =each.value.configname 
      subnet_id = var.subnetid[each.value.sub]
      public_ip_address_id = var.pubid[each.value.pubi]
    }
   
 }
