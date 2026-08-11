p_rg = {
  rg1 = {
    name     = "rg_qa_app"
    location = "eastus"
  }

  rg2 = {
    name     = "rg_prod_app"
    location = "westus"
  }
}

p_vnet = {
  vnet1 = {
    name          = "vnet_qa_app"
    location      = "eastus"
    rg_name       = "rg_qa_app"
    address_space = ["192.168.0.0/16"]
  }

  vnet2 = {
    name          = "vnet_prod_app"
    location      = "westus"
    rg_name       = "rg_prod_app"
    address_space = ["10.153.0.0/16"]
  }

}

p_subnet = {
  subnet1 = {
    name             = "subnet_qa_app"
    rg_name          = "rg_qa_app"
    vnet             = "vnet_qa_app"
    address_prefixes = ["192.168.1.0/24"]
  }


  subnet2 = {
    name             = "subnet_prod_app"
    rg_name          = "rg_prod_app"
    vnet             = "vnet_prod_app"
    address_prefixes = ["10.153.1.0/24"]
  }
}

p_public_ip = {
  public1 = {
    name              = "public_qa_app"
    location          = "eastus"
    rg_name           = "rg_qa_app"
    allocation_method = "Static"
    sku               = "Standard"
  }
}

# 

# p_vnetpeering={
#     vnetpeering1={
#         name="peeringvnet1tovnet2"
#         rg_name="rg1"
#         vnet1peering="vnet_qa_app"
#         vnet2peeringid="vnet2"
#     }

#     vnetpeering2={
#         name="peeringvnet2tovnet1"
#         rg_name="rg2"
#         vnet1peering="vnet_prod_app"
#         vnet2peeringid="vnet1"
#     }
# }

p_nic = {
  nic1 = {
    name                          = "vm_nic_qa"
    location                      = "eastus"
    rg_name                       = "rg_qa_app"
    configname                    = "nic_qa"
    private_ip_address_allocation = "Dynamic"
    subnet12                      = "subnet1"
    pubid                         = "public1"
  }
}

p_vm = {
  vm1 = {
    name          = "vm_windows_qa"
    location      = "eastus"
    rg_name       = "rg_qa_app"
    nicid       = "nic1"
    size          = "Standard_B2ms"
    computername  = "window2016"
    adminname     = "gaurav1"
    adminpassword = "gaurav12@"
    osname        = "stg_window"
    caching       = "ReadWrite"
    sat           = "Standard_LRS"
    publisher     = "MicrosoftWindowsServer"
    offer         = "WindowsServer"
    sku           = "2022-datacenter"
    version       = "latest"

  }

}