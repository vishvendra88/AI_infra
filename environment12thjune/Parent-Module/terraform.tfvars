 p_resource_group={
    rg1={
        name="rg_dev_frontend"
        location="eastus"
    }

    rg2={
        name="rg_dev_backend"
        location="eastus"
    }
 }

 p_virtual_network={
    vnet1={
        name="vnet_dev"
        location="eastus"
        rg_name="rg_dev_frontent"
        addressspace=["192.168.0.0/16"]
    }
 }


p_subnet={
    subnet1={
        name="subnet_dev_frontend"
        rg_name="rg_dev_frontend"
        vnet="vnet_dev"
        adderssprefixes=["192.168.1.0/24"]
    }

     subnet2={
        name="subnet_dev_backend"
        rg_name="rg_dev_backend"
        vnet="vnet_dev"
        adderssprefixes=["192.168.2.0/24"]
    }
}

p_public_ip={
    public1={
        name="public_dev_frontend"
        location="eastus"
        rg_name="rg_dev_frontend"
        allocation="Static"
        sku="Standard"
    }

    public2={
        name="public_dev_backend"
        location="eastus"
        rg_name="rg_dev_backend"
        allocation="Static"
        sku="Standard"
    }
}

p_nic={
    nic1={
        name="nic_dev_frontend"
        location="eastus"
        rg_name="rg_dev_frontend"
        configname="frontend"
        allocation="Dynamic"
        pubid="public1"
        subnetid="subnet1"
    }

    nic2={
        name="nic_dev_backend"
        location="eastus"
        rg_name="rg_dev_backend"
        configname="frontend"
        allocation="Dynamic"
        pubid="public1"
        subnetid="subnet1"
    }
}


p_virtual_machine = {
    vm1={
        name="vm_dev_frontend"
        location="eastus"
        rg_name = "rg_dev_frontend"
        nicids = "nic1"
        size = "Standard_L2aos_v4"


        publisher = "Canonical"
        offer = "ubuntu-24_04-lts"
        sku = "server" 
        version = "latest"


        storage_name="stg_dev_frontend"
        caching="ReadWrite"
        create_option="FromImage"
        mdt="Standard_LRS"


        computer_name="ubuntu_dev_frontend"
        admin_user="ubuntu_vishu"
        admin_pass="ubuntu@123"

    }

     vm2={
        name="ubuntu_dev_backend"
        location="eastus"
        rg_name = "rg_dev_backend"
        nicids = "nic2"
        size = "Standard_L2aos_v4"


        publisher = "Canonical"
        offer = "ubuntu-24_04-lts"
        sku = "server" 
        version = "latest"


        storage_name="stg_dev_backend"
        caching="ReadWrite"
        create_option="FromImage"
        mdt="Standard_LRS"


        computer_name="ubuntu_dev_backend"
        admin_user="Gaurav"
        admin_pass="Gaurave@1234"

    }
}