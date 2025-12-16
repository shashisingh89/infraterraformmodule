resource "azurerm_public_ip" "pip" {
  for_each = var.pips
  name                = each.value.pipe_name
  location            = each.value.location
  resource_group_name = each.value.rg_name
  allocation_method   = each.value.allocation_method
  tags = each.value.tags
}
