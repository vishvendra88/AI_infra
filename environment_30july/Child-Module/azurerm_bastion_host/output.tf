output "bastion_ids" {
  description = "Map of Bastion Host IDs"
  value       = { for k, v in azurerm_bastion_host.bastions : k => v.id }
}
