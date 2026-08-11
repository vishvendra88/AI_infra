output "c_subnet_ids" {
    value = {
        for k,v in azurerm_subnet.c_subnet : k=>v.id
    }
  
}
