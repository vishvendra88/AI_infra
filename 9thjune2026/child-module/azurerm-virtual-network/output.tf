output "vnet_ids" {
  value = {
    for k, v in azurerm_virtual_network.vnet_jump : k => v.id
  }
}

output "vnet_names" {
  value = {
    for k, v in azurerm_virtual_network.vnet_jump : k => v.name
  }
}