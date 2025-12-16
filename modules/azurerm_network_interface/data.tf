data "azurerm_subnet" "subnet_id" {
  for_each = var.nics
  name                 = each.value.subnet_name
  virtual_network_name = each.value.veneted_name
  resource_group_name  = each.value.rg_name
}

data "azurerm_network_security_group" "nsg_id" {
  for_each = var.nics
  name                = each.value.nsg_name
  resource_group_name = each.value.rg_name
}

data "azurerm_network_interface" "nic_id" {
  for_each = var.nics

  name                = each.value.nic_name
  resource_group_name = each.value.rg_name
}
