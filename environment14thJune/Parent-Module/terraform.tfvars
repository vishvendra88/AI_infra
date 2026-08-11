 p_resource_group = {
    rg1={
        name="rg_bastion"
        location="eastus"
        managed_by="archana"
    }

     rg2={
        name="rg_dev_Hp"
        location="eastus"
        managed_by="Satish"
    }

     rg3={
        name="rg_test_Hp"
        location="eastus"
        managed_by="uday"
    }
 }

 p_virtual_network = {
    vnet1={
        name="vnet_bastion"
        location="eastus"
        rg_name="rg_bastion"
        address_space=["192.168.0.0/24"]
    }

    vnet2={
        name="vnet_dev_Hp"
        location="eastus"
        rg_name="rg_dev_Hp"
        address_space=["172.31.0.0/24"]
    }


    vnet3={
        name="vnet_test_Hp"
        location="eastus"
        rg_name="rg_test_Hp"
        address_space=["10.0.0.0/24"]
    }
 }

 p_subnet = {
    subnet1={
        name="AzureBastionSubnet"
        rg_name="rg_bastion"
        vnet_name="vnet_bastion"
        address_prefixes=["192.168.1.0/26"]
    }

    subnet2={
        name="subnet_dev_Hp"
        rg_name="rg_dev_HP"
        vnet_name="vnet_dev_Hp"
        address_prefixes=["172.31.1.0/27"]
    }

    subnet3={
        name="subnet_test_Hp"
        rg_name="rg_test_HP"
        vnet_name="vnet_test_Hp"
        address_prefixes=["10.1.0.0/27"]
    }
 }

p_public_ip = {
    publicip1={
        name="bastion"
        location="eastus"
        rg_name="rg_bastion"
        allocation="Static"
    }
}

p_bastion = {
    bastion1={
        name="bastion"
        location="eastus"
        rg_name="rg_bastion"
        configname="bastion_Hp"
        subnetid="subnet1"
        pubid="publicip1"
    }
}


