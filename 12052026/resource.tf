resource "azurerm_resource_group" "dev09-var" {
    for_each = var.y
  name = each.key
  location = "eastus"
  managed_by = each.value
}
