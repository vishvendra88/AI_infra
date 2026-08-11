p_resource_group = {
  rg1 = {
    name     = "rg_dev_ak.ltd"
    location = "eastus"
    managed  = "Ajay"
    tags     = {
        enervioment="dev"
    }
  }

  rg2 = {
    name     = "rg_qa_ak.ltd"
    location = "eastus"
    managed  = "Abhay"
    tags     = {
        enervioment="qa"
    }
  }

  rg3 = {
    name     = "rg_prod_ak.ltd"
    location = "eastus"
    managed  = "archana"
    tags     = {
        enervioment="prod"
    }
  }
} 


p_virtual_network = {
  vnet1={
    name="vnet_dev_ak.ltd"
    location="eastus"
    rg_name="rg_dev_ak.ltd"
    address_space=["192.168.0.0/24"]
    tags={
      enervioment="dev"
    }
  }

  vnet2={
    name="vnet_qa_ak.ltd"
    location="eastus"
    rg_name="rg_qa_ak.ltd"
    address_space=["192.168.1.0/24"]
    tags={
      enervioment="qa"
    }
  }


   vnet3={
    name="vnet_prod_ak.ltd"
    location="eastus"
    rg_name="rg_prod_ak.ltd"
    address_space=["192.168.2.0/24"]
    tags={
      enervioment="prod"
    }
  }
}


p_subnet = {
  subnet1={
    name = "AzureBastionSubnet"
    rg_name = "rg_dev_ak.ltd"
    vnet = "vnet_dev_ak.ltd"
    address_prefixes = ["192.168.0.1/27"]
  }

  subnet2={
    name = "subnet_qa_ak.ltd"
    rg_name = "rg_qa_ak.ltd"
    vnet = "vnet_qa_ak.ltd"
    address_prefixes = ["192.168.1.1/27"]
  }


  subnet3={
    name = "subnet_prod_ak.ltd"
    rg_name = "rg_prod_ak.ltd"
    vnet = "vnet_prod_ak.ltd"
    address_prefixes = ["192.168.2.1/27"]
  }
} 

p_public_ip = {
  publicip1={
    name = "public_dev_akltd"
    location = "eastus"
    rg_name = "rg_dev_ak.ltd"
    allocation_method = "Static"
    sku = "Standard"
  }
}

p_bastion = {
  bastion1 = {
    name = "bastion_dev_ak"
    location = "eastus"
    rg_name = "rg_dev_ak.ltd"
    configname = "bastion1"
    sub = "subnet1" 
    pubi = "publicip1"
  }
}
