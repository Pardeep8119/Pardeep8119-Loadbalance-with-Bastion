rg_lb02 = {
  rg_01 = {
    name = "rg-lb-dev"
    location = "Central India"
  }
}
sg_lb02 = {
  sg_01 = {
    name = "sgdevlb01"
    location = "central India"
    resource_group_name = "rg-lb-dev"
    account_tier = "Standard"
    account_replication_type = "LRS"
  }
}
vnet_lb02 = {
  vnet_01 = {
    name = "vnet-lb-dev"
    location = "Central India"
    resource_group_name = "rg-lb-dev"
     address_space = ["10.0.0.0/16"]
  }
}

subnet_lb02 = {
  subnet_01 = {
    name = "subnet-lb-dev"
    location = "Central_India"
    resource_group_name = "rg-lb-dev"
        virtual_network_name = "vnet-lb-dev"
        address_prefixes = ["10.0.1.0/24"]
    }

  }
 nic_lb02 = {
   nic_001 = {
    name = "nic-lb-dev"
    location = "Central India"
    resource_group_name = "rg-lb-dev"
    ip_configuration_name = "ip-configuration-lb-dev"
    private_ip_address_allocation = "Dynamic"
    virtual_network_name = "vnet-lb-dev"
    subnet_name = "subnet-lb-dev"
   }
 }

 vm_lb02 = {
   vm_001 = {
     name = "vm01-lb-dev"
     location = "Central India"
    resource_group_name = "rg-lb-dev"
    nic_name = "nic-lb-dev"
    size = "Standard_F2"
    admin_username = "adminuser"
    admin_password = "Password@1234"
    disable_password_authentication = "false"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"   
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
   }
 }