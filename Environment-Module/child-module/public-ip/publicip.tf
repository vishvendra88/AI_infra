resource "azurerm_public_ip" "publicip" {
    for_each = var.p 
    name = each.value.n 
    location =each.value.l
    resource_group_name = each.value.g 
    allocation_method = each.value.method
  
}