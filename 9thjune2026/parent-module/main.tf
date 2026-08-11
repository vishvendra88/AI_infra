module "resource_groups_module" {
  source  = "../child-module/resource-group"
  rg_jump = var.rgs 

}


module "vnet_module" {
  source    = "../child-module/azurerm-virtual-network"
  vnet_jump = var.virtual_network

  rg_names = module.resource_groups_module.rg_names
}

module "subnetwok_module" {
  source   = "../child-module/azurerm-subnet"
  sub_jump = var.subnetwork

 
}

module "netwokinterface_module" {
  source = "../child-module/azurerm-nic"
  nsg_jump=var.networkinterface
 
}

module "networknsg" {
  source   = "../child-module/azurerm-nsg"
  nsg_jump = var.networknsg
}

module "public_ip_module" {
  source         = "../child-module/azurerm-public-ip"
  public_ip_jump = var.public
}


module "azurerm_windows_virtual_machine_module" {
  source        = "../child-module/azurerm-virtual-machine"
  vm_jumpserver = var.vm_jumpserver 

   
}