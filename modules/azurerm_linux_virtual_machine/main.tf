resource "azurerm_linux_virtual_machine" "vm" {
  for_each = var.vms
  name                = each.value.vm_name
  resource_group_name = each.value.rg_name
  location            = each.value.location
  size                = each.value.size
  admin_username      = each.value.admin_username
  network_interface_ids = [
    data.azurerm_network_interface.networkids[each.key].id,
  ]

  dynamic admin_ssh_key {
    for_each = each.value.admin_ssh_key
    content {
       username   = admin_ssh_key.value.username
       public_key = admin_ssh_key.value.public_key
        }
    }
   

  dynamic os_disk {
    for_each = each.value.os_disk
    content {
    caching              = os_disk.value.caching
    storage_account_type = os_disk.value.storage_account_type
      
    }
  
  }

  dynamic source_image_reference {
   for_each =  each.value.source_image_reference
    content {
    publisher =     source_image_reference.value.publisher
    offer     =     source_image_reference.value.offer
    sku       =     source_image_reference.value.sku
    version   =     source_image_reference.value.version
      
    }
   
  }
}