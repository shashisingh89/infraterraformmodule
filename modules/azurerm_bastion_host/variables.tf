variable "bsns" {
    type = map(object({
        bsn_name                = string
        location            = string
        rg_name = string
        subnet_name         = string
        veneted_name      = string
        pipe_name          = string
        ip_configuration    = map(object({
            name                 = string
        }))   
    }))
  
  
}