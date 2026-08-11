output "public_ip_ids" {
  value = {
    for k, v in azurerm_public_ip.Public_ip_jump : k => v.id
  }
}