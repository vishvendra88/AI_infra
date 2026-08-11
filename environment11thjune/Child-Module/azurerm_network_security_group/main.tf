resource "azurerm_network_security_group" "c_nsg" {
    for_each = var.c_nsg 
    name = each.value.name 
    location = each.value.location
    resource_group_name = each.value.rg_name 
 

 security_rule = {
    name                       = each.value.rulename
    priority                   = each.value.priority 
    direction                  = each.value.direction 
    access                     = each.value.access 
    protocol                   = each.value.protocol 
    source_port_range          = each.value.spr 
    destination_port_range     = each.vale.dpr 
    source_address_prefix      = each.value.sap
    destination_address_prefix = each.value.dap
 }
  
}
