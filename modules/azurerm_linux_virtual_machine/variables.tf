variable "vms" {
    type = map(object({
        vm_name                = string
        rg_name = string
        network_interface_names = string
        location            = string
        size                = string
        admin_username      = string
        admin_ssh_key       = list(object({
            username   = string
            public_key = string
        }))
        os_disk = map(object({
            caching              = string
            storage_account_type = string
        }))
        source_image_reference = map(object({
            publisher = string
            offer     = string
            sku       = string
            version   = string
        }))
    }))
  

}