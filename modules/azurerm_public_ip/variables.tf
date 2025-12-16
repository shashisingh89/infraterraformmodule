variable "pips" {
    type = map(object({
        pipe_name                = string
        location            = string
        rg_name = string
        allocation_method   = string
        tags                = map(string)
    }))
    
  
}