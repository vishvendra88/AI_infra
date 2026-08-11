resource "azurerm_resource_group" "dev" {
     name = "var.x"
     location = "westus"

  
}

resource "azurerm_resource_group" "qa" {
    name = "var.y"
    location = "westus"
}

resource "azurerm_resource_group" "prd" {
    name = "var.z"
    location = "westus"
  
}