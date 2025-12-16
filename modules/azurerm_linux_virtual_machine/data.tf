data "azurerm_network_interface" "networkids" {
for_each = var.vms
  name                = each.value.network_interface_names
  resource_group_name = each.value.rg_name
}
