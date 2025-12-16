variable "vents" {
  type = map(object({
    venet_name                = string
    address_space       = list(string)
    location            = string
    rg_name             = string
  }))
}
