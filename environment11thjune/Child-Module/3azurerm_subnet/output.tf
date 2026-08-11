output "c_subnet_id" {
    value = {
        for k,v in azurerm_subnet.c_subnet : k=>v.id
    }
  
}
