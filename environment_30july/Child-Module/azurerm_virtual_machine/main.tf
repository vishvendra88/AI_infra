resource "azurerm_linux_virtual_machine" "vms" {
  for_each                        = var.vm_map
  name                            = each.value.name
  location                        = each.value.location
  resource_group_name             = each.value.resource_group_name
  size                            = each.value.size
  admin_username                  = each.value.admin_username
  admin_password                  = lookup(each.value, "admin_password", null)
  disable_password_authentication = lookup(each.value, "disable_password_authentication", false)
  network_interface_ids           = each.value.network_interface_ids
  tags                            = lookup(each.value, "tags", null)

  os_disk {
    caching              = lookup(each.value.os_disk, "caching", "ReadWrite")
    storage_account_type = lookup(each.value.os_disk, "storage_account_type", "Standard_LRS")
    disk_size_gb         = lookup(each.value.os_disk, "disk_size_gb", null)
  }

  source_image_reference {
    publisher = lookup(each.value.source_image_reference, "publisher", "Canonical")
    offer     = lookup(each.value.source_image_reference, "offer", "0001-com-ubuntu-server-jammy")
    sku       = lookup(each.value.source_image_reference, "sku", "22_04-lts")
    version   = lookup(each.value.source_image_reference, "version", "latest")
  }
}
