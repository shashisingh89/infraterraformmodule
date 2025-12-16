variable "nics" {
  type = map(object({
    nic_name  = string
    location  = string
    rg_name   = string
    subnet_name      = string
    veneted_name     = string
    ip_configuration = map(object({
      name                          = string
      private_ip_address_allocation = string
    }))
    nsg_name=string
  }))
}
