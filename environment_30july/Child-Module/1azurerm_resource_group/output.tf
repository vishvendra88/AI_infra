output "rg_ids" {
  description = "Map of Resource Group IDs"
  value       = { for k, v in azurerm_resource_group.rgs : k => v.id }
}

output "rg_names" {
  description = "Map of Resource Group names"
  value       = { for k, v in azurerm_resource_group.rgs : k => v.name }
}

output "rg_locations" {
  description = "Map of Resource Group locations"
  value       = { for k, v in azurerm_resource_group.rgs : k => v.location }
}
