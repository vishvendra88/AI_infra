output "rg_ids" {
    value = {
        for k,v in azurerm_resource_group.azurerm_resource_group : k=>v.id
    }
  
}
