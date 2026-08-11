resource "azurerm_window_virtual_machine" "vm_jump" {
    for_each = var.vm_jumpserver
    name=each.value.n 
    location=each.value.l 
    resource_group_name=each.value.g 
    size ="Standard_F2"
    admin_username="jumpserver"
    admin_password="jumpserver@123"
    network_interface_ids = [
  var.nic_ids[each.value.nic]
]

    os_disk{
        caching="ReadWrite"
        storage_account_type="StandardsLRS"

    }  


    source_image_refrence{
        publisher="MIcrosoftWindowServer"
        offer="WindowServer"
        sku="2016-Datacenter"
        version="latest"
    }
}