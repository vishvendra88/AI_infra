module "resource_group_module" {
    source = "../Child-Module/1azurerm_resource_group"
    c_resource_group = var.p_resource_group
  
}


module "virtual_network_module" {
    depends_on = [ module.resource_group_module]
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

module "bastion_module" {
    depends_on = [ module.public_ip_module,module.subnet_module ]
    source = "../Child-Module/azurerm_bastion_host"
    c_bastion = var.p_bastion
    subnetid = module.subnet_module.subnet_ids
    pubid = module.public_ip_module.public_ip_id
  
}