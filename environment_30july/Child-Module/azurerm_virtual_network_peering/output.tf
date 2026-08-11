output "peering_ids" {
  description = "Map of Virtual Network Peering IDs"
  value       = { for k, v in azurerm_virtual_network_peering.peerings : k => v.id }
}
