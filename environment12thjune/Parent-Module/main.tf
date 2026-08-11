module "resource_group_module" {
    source = "../Child-Module/1azurerm_resource_group"
    c_resource_group = var.p_resource_group
  
}

module "virtual_network_module" {
    depends_on = [ module.resource_group_module ]
    source = "../Child-Module/2azurerm_virtual_network"
    c_virtual_network = var.p_virtual_network
  
}

module "subnet_module" {
    depends_on = [ module.virtual_network_module ]
    source = "../Child-Module/3azurerm_subnet"
    c_subnet = var.p_subnet 
}

module "public_ip_module" {
    depends_on = [ module.resource_group_module ]
    source = "../Child-Module/4azurerm_public_ip"
    c_public_ip = var.p_public_ip  
}



module "nic_module" {
    depends_on = [ module.resource_group_module,module.subnet_module,module.public_ip_module ]
    source = "../Child-Module/5azurerm_network_interface"
    c_nic = var.p_nic
    nic_publicid = module.public_ip_module.c_public_ip_ids
    nic_subnetid = module.subnet_module.c_subnet_ids
  
}


module "vm_module" {
    depends_on = [ module.nic_module,module.public_ip_module,module.subnet_module ]
    source = "../Child-Module/azurerm_virtual_machine"
    c_virtual_machine = var.p_virtual_machine 
    nic_id = module.nic_module.c_nic_id
  
}
