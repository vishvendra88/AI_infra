resource "azurerm_subnet" "subnet-jumpserver" {
    for_each = var.subnet
    name = eac
  
}