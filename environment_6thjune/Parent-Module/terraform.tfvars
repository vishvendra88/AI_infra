 
p_resource_group = {
    rg1 ={
        name = "resource_group_api_dev"
        location = "eastus"
    }
}

p_azurerm_virtual_network = {
    vnet1={
        name="virtual_network_api_dev"
        location="eastus"
        rg-name="resource_group_api_dev"
        address_space=["10.153.1.0/16"]
    }
} 


p_azurerm_subnet = {
    subnet1={
        name="subet_vm_api_dev"
        location="eastus"
        rg-name="resource_group_api_dev"
        virtual_network_name="virtual_network_api_dev"
        address_prefixes=["10.153.2.0/24"]
    }
}

azurerm_public_ip = {
    publicip1={
        name="public_ip_api_dev"
        location="eastus"
        rg-name="resource_group_api_dev"
        allocation_method="Static"
    }
}


p_virtual_network_interface = {
    nic1={
        name="nic_api_dev"
        location="eastus"
       rg-name="resource_group_api_dev"
        ipname="nic_api_ipconfig_dev"
        private_ip_address_allocation="Dynamin"
        pubip="publicip1"
        subnetname="subnet1"
    }
}


p_virtual_machine = {
    vm1={
        name="vm_api_dev"
        location="eastus"
       rg-name="resource_group_api_dev"
        nicname="nic1"
        vm_size="Standard_L2aos_v4"
        

        publisher="Canonical"
        offer="ubuntu-24_04-lts"
        sku="server"
        version="latest"


        os_disk_name="api_os_dev"
        caching="ReadWrite"
        create_option="FromImage"
        managed_disk_type="Standard_LRS"


        computer_name="ubuntu_api_dev"
        admin_username="Gaurav@api"
        admin_password="Gaurave@1234"
    }
}


p-nsg = {
  nsg = {
    name= "nsg_api_dev"
    location                   = "eastus"
    rg-name                   = "resource_group_api_dev"
    security_rule_name         = "api_dev"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

# p_nsg_assocation={
#     assoc1={
#     subnetids="subet_vm_api_dev"
#     nsgids="nsg_api_dev"
# }
# }