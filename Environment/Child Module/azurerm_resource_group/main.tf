resource "azurerm_resource_group" "rg_lb" {
    for_each = var.rg_lb01
  name = each.value.name
  location = each.value.location
}

