resource "azurerm_virtual_machine" "virtual_machine" {
    for_each = var.c_virtual_machine 
    name = each.value.name 
    location = each.value.location 
    resource_group_name = each.value.rg_name 

    network_interface_ids = [var.nic_id[each.value.nicids]]
    vm_size = each.value.size 

    storage_image_reference{
        publisher = each.value.publisher 
        offer =each.value.offer
        sku =each.value.sku 
        version = each.value.version 

    }


    storage_os_disk{
        name=each.value.storage_name 
        caching=each.value.caching 
        create_option = each.value.create_option 
        managed_disk_type = each.value.mdt 
    }

    os_profile {
      computer_name = each.value.computer_name 
      admin_username = each.value.admin_user 
      admin_password = each.value.admin_pass 
    }

    os_profile_linux_config{
        disable_password_authentication = false
    }
  
}
