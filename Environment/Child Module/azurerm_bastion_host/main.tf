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
resource "azurerm_bastion_host" "bastion_lb" {
    for_each = var.bastionlb01
    name = each.value.name
    resource_group_name = each.value.resource_group_name
    location = each.value.location
    ip_configuration {
      name = "IpAzureBastion"
      subnet_id = []
      public_ip_address_id = []
    }
}



