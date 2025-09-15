data "azurerm_network_interface" "nic_lb" {
    for_each = var.vm_lb01
  name                = each.value.nic_name
  resource_group_name = each.value.resource_group_name
}