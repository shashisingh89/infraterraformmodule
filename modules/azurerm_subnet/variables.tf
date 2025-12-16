variable "subnets" {
  type = map(object({
    subnet_name      = string
    rg_name          = string
    venet            = string
    address_prefixes = list(string)
  }))

}
