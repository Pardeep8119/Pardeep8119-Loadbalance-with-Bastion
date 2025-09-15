data "azurerm_subnet" "subnet_lb" {
for_each = var.nic_lb01
  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}