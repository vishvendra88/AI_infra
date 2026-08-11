resource "azurerm_public_ip" "Public_ip_jump" {
    for_each = var.public_ip_jump 
    name = each.value.n 
    resource_group_name = each.value.g 
    location = each.value.l 
    allocation_method = "Static"
  
}