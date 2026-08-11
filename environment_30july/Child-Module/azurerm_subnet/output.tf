output "subnet_ids" {
  description = "Map of Subnet IDs"
  value       = { for k, v in azurerm_subnet.subnets : k => v.id }
}

output "subnet_names" {
  description = "Map of Subnet names"
  value       = { for k, v in azurerm_subnet.subnets : k => v.name }
}
