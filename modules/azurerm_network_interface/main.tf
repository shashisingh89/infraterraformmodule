resource "azurerm_network_interface" "nic" {
    for_each = var.nics
  name                = each.value.nic_name
  location            = each.value.location
  resource_group_name = each.value.rg_name

dynamic "ip_configuration" {
  for_each = each.value.ip_configuration
  content {
    name                          = ip_configuration.value.name
    subnet_id                     = data.azurerm_subnet.subnet_id[each.key].id
    private_ip_address_allocation = ip_configuration.value.private_ip_address_allocation
  }
}

/*
  dynamic ip_configuration {
   for_each = each.value.ip_configuration == null ? {} : each.value.ip_configuration
    content {
    name                          = each.value.ip_configuration[key.id].name
    subnet_id                     = each.value.ip_configuration[key.id].subnet_id
    private_ip_address_allocation = each.value.private_ip_address_allocation
  }
}*/
}


resource "azurerm_network_interface_security_group_association" "nsg_assoc" {
  for_each = var.nics
  network_interface_id      = data.azurerm_network_interface.nic_id[each.key].id
  network_security_group_id = data.azurerm_network_security_group.nsg_id[each.key].id
}
