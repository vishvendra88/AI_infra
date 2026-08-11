module "p_resource_group_module" {
    source = "../Child-Module/1azurerm_resource_group"
    c_resource_group = var.p_resource_group
  
}

module "p_azurerm_virtual_network_module" {
    depends_on = [ module.p_resource_group_module ]
    source = "../Child-Module/2azurerm_virtual_network"
    c_virtual_network = var.p_azurerm_virtual_network
    
  
}

module "p_azurerm_subnet_module" {
    depends_on = [ module.p_azurerm_virtual_network_module ]
    source = "../Child-Module/3azurerm_subnet"
    c_azurerm_subnet = var.p_azurerm_subnet
  
}

module "p_public_ip" {
    depends_on = [ module.p_resource_group_module ]
    source = "../Child-Module/4azurerm_public_ip"
    c_azurerm_public_ip = var.azurerm_public_ip
  
}

module "p_virtual_network_interface_module" {
    depends_on = [ module.p_resource_group_module ,module.p_azurerm_subnet_module ,module.p_public_ip ]
    
    source = "../Child-Module/azurerm_network_interface"
    c_virtual_network_interface = var.p_virtual_network_interface


    c_azurerm_subnet_ids = module.p_azurerm_subnet_module.c_azurerm_subnet_ids 
    c_azurerm_public_ip_ids =module.p_public_ip.c_azurerm_public_ip_ids
  
}

module "p_vm_module" {
    depends_on = [ module.p_virtual_network_interface_module ,module.p_azurerm_virtual_network_module,module.p_azurerm_subnet_module ]
    source = "../Child-Module/azurerm_virtual_machine"
    c_virtual_machine = var.p_virtual_machine
    nic_ids=module.p_virtual_network_interface_module.azurerm_network_interface_ids
    
  
} 

module "p_nsg_module" {
    depends_on = [ module.p_resource_group_module ,module.p_azurerm_virtual_network_module ] 
    source = "../Child-Module/azurerm_network_security_group"
    c_nsg = var.p-nsg
  
}

# module "p_nsg_assocation" {
#     depends_on = [ module.p_nsg_module ]
#     source = "../Child-Module/assocation"
#     c_nsg_assocation = var.p_nsg_assocation 
#     subnetids = module.p_azurerm_subnet_module.c_azurerm_subnet_ids
#     nsgids = module.p_nsg_module.c_nsg_ids
  
# }


