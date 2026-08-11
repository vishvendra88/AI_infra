resource "azurerm_virtual_machine" "todo-dev-01" {
  name                  = "${var.name}-vm"
  location              = azurerm_resource_group.rg-dev10.location
  resource_group_name   = azurerm_resource_group.rg-dev10.name
  network_interface_ids = [azurerm_network_interface.Ubuntu1-nic.id]
  vm_size               = "standard_DS1_V2"



  storage_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "24_04-lts"
    version   = "latest"
  }
  storage_os_disk {
    name              = "myosdisk1"
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"
  }
  os_profile {
    computer_name  = "ubuntu"
    admin_username = "ubuntutodo"
    admin_password = "ubuntutodo@123"
  }
  os_profile_linux_config {
    disable_password_authentication = false
  }

}

