resource "azurerm_public_ip" "public_ip" {
    for_each = var.c_public_ip 
    name = each.value.name 
    location=each.value.location 
    resource_group_name = each.value.rg_name
    allocation_method = each.value.allocation_method 
    sku=each.value.sku 
    
  
}