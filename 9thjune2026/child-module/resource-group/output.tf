output "rg_output" {
  value = {
    for k, v in azurerm_resource_group.rg_jump1 : k => v.name
  }
}

