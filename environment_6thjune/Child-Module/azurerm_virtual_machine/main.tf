resource "azurerm_virtual_machine" "virtual_machine" {
        for_each = var.c_virtual_machine 
        name = each.value.name
        location = each.value.location 
        resource_group_name = each.value.rg-name
        network_interface_ids = [var.nic_ids[each.value.nicname]]
        vm_size = each.value.vm_size 


        storage_image_reference {
          publisher = each.value.publisher 
          offer = each.value.offer 
          sku = each.value.sku
          version = each.value.version

           }

           storage_os_disk {
             name = each.value.os_disk_name
             caching = each.value.caching
             create_option = each.value.create_option
             managed_disk_type =  each.value.managed_disk_type

           
        } 

        os_profile {
          
          computer_name = each.value.computer_name
          admin_username = each.value.admin_username
          admin_password = each.value.admin_password
        }

        os_profile_linux_config {
          disable_password_authentication = false

        }
        } 

        

