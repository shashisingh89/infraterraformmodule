resource "azurerm_virtual_network" "vented" {
  for_each = var.venteds  
  name                = each.value.veneted_name
  location            = each.value.location
  resource_group_name = each.value.rg_name
  address_space       = each.value.address_space
  dns_servers         = each.value.dns_servers
dynamic subnet {
    for_each = each.value.subnets == null ? {} : each.value.subnets
    content {
      name             = subnet.value.name
      address_prefixes = subnet.value.address_prefixes
    }
  }

  tags = each.value.tags
}

resource "azurerm_subnet_network_security_group_association" "subnet_nsg" {
  for_each = var.venteds

  subnet_id                 = data.azurerm_subnet.subnet_id[each.key].id
  network_security_group_id = data.azurerm_network_security_group.nsg_id[each.key].id
}
