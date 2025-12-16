variable "venteds" {
  type = map(object({
    veneted_name  = string
    location      = string
    rg_name       = string
    subnet_name   = string
    nsg_name      = string
    address_space = optional(list(string))
    dns_servers   = optional(list(string))
    subnets = map(object({
      name             = string
      address_prefixes = list(string)
    }))

    tags = map(string)
  }))

}
