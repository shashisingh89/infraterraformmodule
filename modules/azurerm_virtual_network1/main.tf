resource "azurerm_virtual_network" "venet" {
  for_each = var.vents
  name                = each.value.venet_name
  address_space       = each.value.address_space
  location            = each.value.location
  resource_group_name = each.value.rg_name 

}