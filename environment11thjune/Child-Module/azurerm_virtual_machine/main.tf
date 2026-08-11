resource "azurerm_virtual_machine" "c_vm" {
  for_each = var.c_vm

  name                  = each.value.name
  location              = each.value.location
  resource_group_name   = each.value.rg_name
  vm_size               = each.value.size
  network_interface_ids = [var.nicid_vm[each.value.nicid]]

  os_profile {
    computer_name  = each.value.computername
    admin_username = each.value.adminname
    admin_password = each.value.adminpassword
  }

  storage_os_disk {
  name              = "${each.value.name}-osdisk"
  caching           = each.value.caching
  create_option     = "FromImage"
  managed_disk_type = each.value.sat
}

  storage_image_reference {
  publisher = each.value.publisher
  offer     = each.value.offer
  sku       = each.value.sku
  version   = each.value.version
}

os_profile_windows_config {
  provision_vm_agent = true 
  enable_automatic_upgrades = true 

}
}