output "nic_ids" {
  description = "Map of Network Interface IDs"
  value       = { for k, v in azurerm_network_interface.nics : k => v.id }
}
