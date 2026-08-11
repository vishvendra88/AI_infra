 output "c_bastion_ids" {
    value = {
        for k,v in azuazurerm_bastion_host.c_bastion :k=>v.id
    }
   
 }
