module "rg_module" {
  source = "../Child-Module/1azurerm_resource_group"
  c_rgs  = var.p_rg

}

module "vnet_module" {
    depends_on = [ module.rg_module ]
  source = "../Child-Module/2azurerm_virtual_network"
  c_vnet = var.p_vnet

}

module "sub_module" {
    depends_on = [ module.vnet_module ]
  source   = "../Child-Module/3azurerm_subnet"
  c_subnet = var.p_subnet



}

module "pub_module" {
    depends_on = [ module.rg_module ]
  source      = "../Child-Module/4azurerm_public_ip"
  c_public_ip = var.p_public_ip

}

module "nic_module" {
    depends_on = [ module.rg_module,module.pub_module,module.pub_module ]
  source    = "../Child-Module/azurerm_network_interface"
  c_nic     = var.p_nic
  subnetid  = module.sub_module.c_subnet_id
  publicid1 = module.pub_module.c_public_ip_id

}

module "vm_module" {
    depends_on = [ module.nic_module ]
  source   = "../Child-Module/azurerm_virtual_machine"
  c_vm     = var.p_vm
  nicid_vm = module.nic_module.c_nic_output

}
