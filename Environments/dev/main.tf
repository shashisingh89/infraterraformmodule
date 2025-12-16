
module "rgs" {
  source = "../../modules/azurerm_resource_group"
  rgs    = var.rgs

}

module "stgs" {
  depends_on = [module.rgs]
  source     = "../../modules/azurerm_storage_account"
  stgs       = var.stgs

}

module "vents" {
  depends_on = [module.rgs]
  source     = "../../modules/azurerm_virtual_network"
  venteds    = var.venteds
}

# module "subnets" {
#    depends_on=[module.vents,module.rgs]
#   source="../../modules/azurerm_subnet"
#   subnets = var.subnets     
#}

module "nics" {
  depends_on = [module.rgs, module.vents]
  source     = "../../modules/azurerm_network_interface"
  nics       = var.nics
}
module "nsgs" {
  depends_on = [module.rgs]
  source     = "../../modules/azurerm_network_security_group"
  nsgs       = var.nsgs

}


module "vms" {
  depends_on = [module.rgs, module.nics]
  source     = "../../modules/azurerm_linux_virtual_machine"
  vms        = var.vms

}
module "pips" {
  depends_on = [module.rgs]
  source     = "../../modules/azurerm_public_ip"
  pips       = var.pips
}

module "bsns" {

  depends_on = [module.rgs, module.pips, module.vents]
  source     = "../../modules/azurerm_bastion_host"
  bsns       = var.bsns
}