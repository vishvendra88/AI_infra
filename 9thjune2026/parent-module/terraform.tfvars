rgs = {
  rg1 = {
    n = "resource_group_windows"
    l = "eastus"
  }


}

virtual_network = {
  vnet1 = {
    n  = "vnet_windows"
    l  = "eastus"
    rg  = "rg1"
    ad = ["192.168.1.0/24"]
  }



}

subnetwork = {
  subnet1 = {
    n      = "subnet_windows"
    g      = "resource_group_windows"
    vnet   = "vnet1"
    addpre = ["192.168.1.0/27"]
  }


}


networkinterface = {
  nic1 = {
    n = "nic_windows"
    l = "eastus"
    g = "resource_group_windows"

    subnet_id            = "subnet1"
    public_ip_address_id = "pi1"
  }
}



public = {
  pi1 = {
    n                 = "pi_windows"
    g                 = "resource_group_windows"
    l                 = "eastus"
    allocation_method = "Static"
  }

}

networknsg = {
  nsg_jump = {
    nsg1 = {
      n   = "nsg_windows"
      l   = "eastus"
      g   = "resource_group_windows"
      pro = "Tcp"
      p   = "3389"
    }
  }
}


vm_jumpserver = {
  vm1 = {
    n   = "jump-vm-01"
    l   = "eastus"
    g   = "resource_group_windows"
    nic = "nic1"
  }
}