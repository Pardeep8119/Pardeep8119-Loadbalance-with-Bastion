module "resource_group" {
    source = "../Child Module/azurerm_resource_group"
    rg_lb01 = var.rg_lb02
}
module "storage_account" {
    source = "../Child Module/azurerm_storage_account"
    sg_lb01 = var.sg_lb02
    depends_on = [ module.resource_group ]
}

module "virtual_network" {
    source = "../Child Module/azurerm_virtual_network"
    vnet_lb01 = var.vnet_lb02
    depends_on = [ module.resource_group ]
  }
 module "subnet_for_VM" {
    source = "../Child Module/azurerm_subnet"
    subnet_lb01 = var.subnet_lb02
    depends_on = [ module.virtual_network ]
   
 }
 module "network_interface_id" {
    source = "../Child Module/azurerm_nic"
    nic_lb01 = var.nic_lb02
    depends_on = [ module.resource_group ]
  }
  module "azurerm_linux_virtual_machine" {
    source = "../Child Module/azurerm_linux_virtual_machine"
    vm_lb01 = var.vm_lb02
    depends_on = [  module.network_interface_id, module.resource_group ]
  }
 