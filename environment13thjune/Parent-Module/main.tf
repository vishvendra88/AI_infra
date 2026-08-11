module "resource_group_module" {
  source           = "../Child-Module/azurerm_resource_group"
  c_resource_group = var.p_resource_group

}

module "virtual_netwok_module" {
  depends_on = [module.resource_group_module]

  source = "../Child-Module/azurerm_virtual_network"

  c_virtual_network = var.p_virtual_network

}

module "vnet_peering_module" {
  depends_on = [module.virtual_netwok_module]

  source = "../Child-Module/azurerm_virtual_network_peering"

  c_vnet_peering = var.p_vnet_peering

  vnet2_peering = module.virtual_netwok_module.c_virtual_network_ids
}