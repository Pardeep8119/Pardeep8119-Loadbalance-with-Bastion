resource "azurerm_resource_group" "rg_lb" {
  name = "rgforlb"
  location = "East Us"
}

# resource "azurerm_storage_account" "sg_lb" {
#     name = "sgforlb"
#     location = "East Us"
#     resource_group_name = azurerm_resource_group.rg_lb.name
#     account_tier = "Standard"
#     account_replication_type = "LRS"
  
# }

resource "azurerm_virtual_network" "vnet_lb" {
    name = "vnetforlb"
    location = "East Us"
     resource_group_name = azurerm_resource_group.rg_lb.name
    address_space = ["10.0.0.0/16"]
  }

  resource "azurerm_subnet" "subnet_lb" {
    name = "subnetforlb"
     resource_group_name = azurerm_resource_group.rg_lb.name
    virtual_network_name = azurerm_virtual_network.vnet_lb.name
    address_prefixes = ["10.0.1.0/24"]
    
  }

  resource "azurerm_network_interface" "nic_lb" {
    name = "nicforlb"
    location = "East Us"
     resource_group_name = azurerm_resource_group.rg_lb.name
    ip_configuration {
       name = "ipforlb"
       subnet_id = azurerm_subnet.subnet_lb.id
       private_ip_address_allocation = "Dynamic"
   
  }
  }

  

  resource "azurerm_linux_virtual_machine" "vm01_lb" {
    name = "vm01-lb"
    resource_group_name = azurerm_resource_group.rg_lb.name
    location = "East Us"
    size = "Standard_F2"
    admin_username = "adminuser"
    admin_password = "Password@1234"
    disable_password_authentication = false
    network_interface_ids = [azurerm_network_interface.nic_lb.id]
     os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}
  
  resource "azurerm_bastion_host" "bastion_lb" {
    name = "bastion-lb"
    resource_group_name = azurerm_resource_group.rg_lb.name
    location = "East Us"

    ip_configuration {
      name = "IpAzureBastion"
      subnet_id = azurerm_subnet.bastion_subnet.id
      public_ip_address_id = azurerm_public_ip.pip_lb.id
    
    }
    
  }
  resource "azurerm_subnet" "bastion_subnet" {
  name                 = "AzureBastionSubnet"  
  resource_group_name  = azurerm_resource_group.rg_lb.name
  virtual_network_name = azurerm_virtual_network.vnet_lb.name
  address_prefixes     = ["10.0.3.0/27"] 
  }
    resource "azurerm_public_ip" "pip_lb" {
    name = "pip-lb"
    location = "East Us"
     resource_group_name = azurerm_resource_group.rg_lb.name
    allocation_method = "Static"
   
  }

  resource "azurerm_lb" "lb_code" {
    name = "lbforvm"
    location = "East Us"
    resource_group_name = azurerm_resource_group.rg_lb.name
    frontend_ip_configuration {
      name = "frontendpublicip"
      public_ip_address_id = azurerm_public_ip.pip_lb.id
    }
  }

resource "azurerm_lb_backend_address_pool" "ackEndAddressPool_lb" {
  loadbalancer_id = azurerm_lb.lb_code.id
  name            = "BackEndAddressPool"
}

resource "azurerm_lb_rule" "lb_rule" {
  loadbalancer_id                = azurerm_lb.lb_code.id
  name                           = "LBRule"
  protocol                       = "Tcp"
  frontend_port                  = 80
  backend_port                   = 80
  frontend_ip_configuration_name = "PublicIPAddress"
}

resource "azurerm_lb_probe" "lb_probe" {
  loadbalancer_id = azurerm_lb.lb_code.id
  name            = "ssh-running-probe"
  port            = 22
}

resource "azurerm_network_interface_backend_address_pool_association" "lb_association" {
  network_interface_id    = azurerm_network_interface.nic_lb.id
  ip_configuration_name   = "testconfiguration1"
  backend_address_pool_id = azurerm_lb_backend_address_pool.ackEndAddressPool_lb.id
}



