data "azurerm_subnet" "bastion_subnet_id" {
  for_each = var.bsns
  name                 = each.value.subnet_name
  virtual_network_name = each.value.veneted_name
  resource_group_name  = each.value.rg_name
}


data "azurerm_public_ip" "pip_id" { 
    for_each = var.bsns
  name                =     each.value.pipe_name
  resource_group_name = each.value.rg_name
}

