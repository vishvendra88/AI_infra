rgs_dev = {
  rg1 = {
    name     = "dev-rg"
    location = "East US"
    tags = {
      environment = "dev"
      managed_by  = "terraform"
    }
  }
}

vnets_dev = {
  vnet1 = {
    name                = "dev-vnet"
    location            = "East US"
    resource_group_name = "dev-rg"
    address_space       = ["10.0.0.0/16"]
    tags = {
      environment = "dev"
    }
  }
}

subnets_dev = {
  subnet1 = {
    name                 = "dev-subnet"
    resource_group_name  = "dev-rg"
    virtual_network_name = "dev-vnet"
    address_prefixes     = ["10.0.1.0/24"]
  }
  bastion_subnet = {
    name                 = "AzureBastionSubnet"
    resource_group_name  = "dev-rg"
    virtual_network_name = "dev-vnet"
    address_prefixes     = ["10.0.2.0/26"]
  }
}

nsgs_dev = {
  nsg1 = {
    name                = "dev-nsg"
    location            = "East US"
    resource_group_name = "dev-rg"
    security_rules = [
      {
        name                   = "AllowSSH"
        priority               = 100
        direction              = "Inbound"
        access                 = "Allow"
        protocol               = "Tcp"
        destination_port_range = "22"
        source_address_prefix  = "*"
      },
      {
        name                   = "AllowHTTP"
        priority               = 200
        direction              = "Inbound"
        access                 = "Allow"
        protocol               = "Tcp"
        destination_port_range = "80"
        source_address_prefix  = "*"
      }
    ]
  }
}

pips_dev = {
  pip_vm = {
    name                = "dev-vm-pip"
    location            = "East US"
    resource_group_name = "dev-rg"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
  pip_bastion = {
    name                = "dev-bastion-pip"
    location            = "East US"
    resource_group_name = "dev-rg"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
}

nics_dev = {
  nic1 = {
    name                = "dev-vm-nic"
    location            = "East US"
    resource_group_name = "dev-rg"
    ip_configuration = {
      name       = "ipconfig1"
      subnet_key = "subnet1"
      pip_key    = "pip_vm"
    }
  }
}

vms_dev = {
  vm1 = {
    name                            = "dev-linux-vm"
    location                        = "East US"
    resource_group_name             = "dev-rg"
    size                            = "Standard_B1s"
    admin_username                  = "devadmin"
    admin_password                  = "P@ssw0rd1234!"
    disable_password_authentication = false
    nic_keys                        = ["nic1"]
    os_disk = {
      caching              = "ReadWrite"
      storage_account_type = "Standard_LRS"
    }
    source_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    }
  }
}

bastions_dev = {
  bastion1 = {
    name                = "dev-bastion"
    location            = "East US"
    resource_group_name = "dev-rg"
    sku                 = "Basic"
    ip_configuration = {
      name       = "bastion-ipconfig"
      subnet_key = "bastion_subnet"
      pip_key    = "pip_bastion"
    }
  }
}

peerings_dev = {}
