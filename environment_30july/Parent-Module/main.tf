module "resource_group" {
  source = "../Child-Module/1azurerm_resource_group"
  c_rgs  = var.rgs_dev
}

module "virtual_network" {
  source     = "../Child-Module/azurerm_virtual_network"
  vnet_map   = var.vnets_dev
  depends_on = [module.resource_group]
}

module "subnet" {
  source     = "../Child-Module/azurerm_subnet"
  subnet_map = var.subnets_dev
  depends_on = [module.virtual_network]
}

module "network_security_group" {
  source     = "../Child-Module/azurerm_network_security_group"
  nsg_map    = var.nsgs_dev
  depends_on = [module.resource_group]
}

module "public_ip" {
  source     = "../Child-Module/azurerm_public_ip"
  pip_map    = var.pips_dev
  depends_on = [module.resource_group]
}

module "network_interface" {
  source     = "../Child-Module/azurerm_network_interface"
  nic_map    = {
    for k, v in var.nics_dev : k => merge(v, {
      ip_configuration = merge(v.ip_configuration, {
        subnet_id            = module.subnet.subnet_ids[v.ip_configuration.subnet_key]
        public_ip_address_id = lookup(v.ip_configuration, "pip_key", null) != null ? module.public_ip.pip_ids[v.ip_configuration.pip_key] : null
      })
    })
  }
  depends_on = [module.subnet, module.public_ip]
}

module "virtual_machine" {
  source  = "../Child-Module/azurerm_virtual_machine"
  vm_map  = {
    for k, v in var.vms_dev : k => merge(v, {
      network_interface_ids = [for nic_key in v.nic_keys : module.network_interface.nic_ids[nic_key]]
    })
  }
  depends_on = [module.network_interface]
}

module "bastion_host" {
  source      = "../Child-Module/azurerm_bastion_host"
  bastion_map = {
    for k, v in var.bastions_dev : k => merge(v, {
      ip_configuration = merge(v.ip_configuration, {
        subnet_id            = module.subnet.subnet_ids[v.ip_configuration.subnet_key]
        public_ip_address_id = module.public_ip.pip_ids[v.ip_configuration.pip_key]
      })
    })
  }
  depends_on  = [module.subnet, module.public_ip]
}

module "virtual_network_peering" {
  source      = "../Child-Module/azurerm_virtual_network_peering"
  peering_map = var.peerings_dev
  depends_on  = [module.virtual_network]
}
