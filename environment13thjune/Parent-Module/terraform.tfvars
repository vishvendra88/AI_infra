p_resource_group = {
  rg1 = {
    name       = "rg_dev_frontend"
    location   = "westus"
    managed_by = "shiv"
  }


  rg2 = {
    name       = "rg_prod_frontend"
    location   = "eastus"
    managed_by = "gaurav"
  }

   rg3 = {
    name       = "rg_test_frontend"
    location   = "centralindia"
    managed_by = "anish"
  }
}

p_virtual_network = {
  vnet1 = {
    name          = "vnet_dev_frontend"
    location      = "westus"
    rg_name       = "rg_dev_frontend"
    address_space = ["192.168.0.0/16"]
  }


  vnet2 = {
    name          = "vnet_prod_frontend"
    location      = "eastus"
    rg_name       = "rg_prod_frontend"
    address_space = ["172.168.0.0/16"]
  }
}

p_vnet_peering = {
  vnet_peering1 = {
    name          = "vnet1_vnet2_peering"
    rg_name       = "rg_dev_frontend"
    vnet1_peering = "vnet1"
    vnetpeering1  = "vnet2"

  }
}
