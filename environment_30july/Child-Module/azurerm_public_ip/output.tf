output "pip_ids" {
  description = "Map of Public IP IDs"
  value       = { for k, v in azurerm_public_ip.pips : k => v.id }
}

output "pip_ip_addresses" {
  description = "Map of Public IP addresses"
  value       = { for k, v in azurerm_public_ip.pips : k => v.ip_address }
}
