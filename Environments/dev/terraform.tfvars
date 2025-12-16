rgs = {
  "rg1" = {
    name       = "dev-rg1"
    location   = "Central India"
    managed_by = "team-a"
    tags = {
      env = "dev"
    }
  }


  "rg2" = {
    name       = "product-rg"
    location   = "Central India"
    managed_by = "team-a"
    tags = {
      env = "production"
    }
  }

}


stgs = {

  stg1 = {
    stg_name                 = "devstgs4"
    location                 = "Central India"
    rg_name                  = "dev-rg1"
    account_tier             = "Standard"
    account_replication_type = "GRS"
    tags = {
      env = "devstroage"
    }
  }

  stg1 = {
    stg_name                 = "productstgs4"
    location                 = "Central India"
    rg_name                  = "product-rg"
    account_tier             = "Standard"
    account_replication_type = "GRS"
    tags = {
      env = "prodstroage"
    }
  }
}

vents = {
  venet1 = {
    venet_name    = "dev-venet1"
    address_space = ["10.0.0.0/16"]
    location      = "Central India"
    rg_name       = "dev-rg1"
  }

  venet2 = {
    venet_name    = "dev-venet2"
    address_space = ["10.1.0.0/16"]
    location      = "Central India"
    rg_name       = "dev-rg1"
  }

  venet3 = {
    venet_name    = "product-venet1"
    address_space = ["10.3.0.0/16"]
    location      = "Central India"
    rg_name       = "product-rg"
  }

  venet4 = {
    venet_name    = "product-venet2"
    address_space = ["10.2.0.0/16"]
    location      = "Central India"
    rg_name       = "product-rg"
  }
}

subnets = {
  subnet1 = {
    subnet_name      = "dev-subnet1"
    rg_name          = "dev-rg1"
    venet            = "dev-venet1"
    address_prefixes = ["10.0.2.0/24"]
  }

  subnet2 = {
    subnet_name      = "dev-subnet2"
    rg_name          = "dev-rg1"
    venet            = "dev-venet1"
    address_prefixes = ["10.0.3.0/24"]
  }

  subnet3 = {
    subnet_name      = "product-subnet1"
    rg_name          = "product-rg"
    venet            = "product-venet1"
    address_prefixes = ["10.3.4.0/24"] # FIXED
  }

  subnet4 = {
    subnet_name      = "product-subnet2"
    rg_name          = "product-rg"
    venet            = "product-venet2"
    address_prefixes = ["10.2.5.0/24"] # FIXED
  }
}


venteds = {
  vented1 = {
    veneted_name  = "dev-vented1"
    location      = "Central India"
    rg_name       = "dev-rg1"
    subnet_name   = "dev-vented1-subnet1"
    nsg_name      = "Dev-1SecurityGroup1"
    address_space = ["10.0.0.0/16"]
    dns_servers   = ["10.0.0.4", "10.0.0.5"]
    subnets = {
      subnet1 = {
        name             = "dev-vented1-subnet1"
        address_prefixes = ["10.0.1.0/24"]
      }
      subnet2 = {
        name             = "dev-vented1-subnet2"
        address_prefixes = ["10.0.2.0/24"]
      }

      bastion = {
        name             = "AzureBastionSubnet"
        address_prefixes = ["10.0.255.0/26"]
      }
    }



    tags = {
      env = "dev-vented"
    }
  }

  vented2 = {
    veneted_name  = "product-vented1"
    location      = "Central India"
    rg_name       = "product-rg"
    subnet_name   = "product-vented1-subnet1"
    nsg_name      = "productSecurityGroup2"
    address_space = ["10.0.0.0/16"]
    dns_servers   = ["10.0.0.4", "10.0.0.5"]
    subnets = {
      subnet1 = {
        name             = "product-vented1-subnet1"
        address_prefixes = ["10.0.1.0/24"]
      }
      subnet2 = {
        name             = "product-vented1-subnet2"
        address_prefixes = ["10.0.2.0/24"]
      }
      bastion = {
        name             = "AzureBastionSubnet"
        address_prefixes = ["10.0.255.0/26"]
      }

    }


    tags = {
      env = "product-vented"
    }
  }


}


nics = {
  nics1 = {
    nic_name     = "dev-nic1"
    location     = "Central India"
    rg_name      = "dev-rg1"
    subnet_name  = "dev-vented1-subnet1"
    veneted_name = "dev-vented1"
    nsg_name     = "Dev-1SecurityGroup1"
    ip_configuration = {
      ipconfig1 = {
        name                          = "ipconfig1"
        private_ip_address_allocation = "Dynamic"
      }
    }
  }

  nics2 = {
    nic_name     = "product-nic1"
    location     = "Central India"
    rg_name      = "product-rg"
    subnet_name  = "product-vented1-subnet1"
    veneted_name = "product-vented1"
    nsg_name     = "productSecurityGroup2"
    ip_configuration = {
      ipconfig1 = {
        name                          = "ipconfig1"
        private_ip_address_allocation = "Dynamic"
      }
    }
  }

}
nsgs = {
  nsg1 = {
    nsg_name = "Dev-1SecurityGroup1"
    location = "Central India"
    rg_name  = "dev-rg1"
    security_rule = {
      rule1 = {
        seqty_name                 = "Allow-SSH"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    }
    tags = {
      environment = "dev-1"
    }
  }
  nsg2 = {
    nsg_name = "productSecurityGroup2"
    location = "Central India"
    rg_name  = "product-rg"

    security_rule = {
      rule1 = {
        seqty_name                 = "Allow-SSH"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    }
    tags = {
      environment = "Production-1"
    }
  }
}
vms = {
  vm1 = {
    vm_name                 = "dev-vm1"
    rg_name                 = "dev-rg1"
    network_interface_names = "dev-nic1"
    location                = "Central India"
    size                    = "Standard_F2"
    admin_username          = "azureuser"
    network_interface_ids   = []
    admin_ssh_key = [
      {
        username   = "azureuser"
        public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQCxr/Wovw1NSqoeYC9/LfVos1XxRzlXdyUKcmzo7dPDLCWRV5te4y23wUvAs8Oidk4ecKnmFljqVYjsWtOaY9x4Hg15JQzy8N2WQ9DuKSuEndU4bnX5pmT8MjQLZ3MwEellHTQ74QtYz6oHgr1knDEL8aaWQeSEtG55k6VYa1cPk6DQ2XzXzpWBSbTHjWQM6HAHYxard1zcaSU9xZSw+qD3F9iQ5NXCbVpetmFGBov9ySVIsag0a8aDTM33nPGDim7CDrVIOldfaBp+Qm1n7Bs/CRXN87oV6Pcf++35SKULCaCZJSEvaXvoHzD+iD1fv9WgkvSO6JxU0MjcOXs0VfUb9i5Ybcxg8gH1xnB68abkQQQXhKUkvlXBphUGVPHIuwTawciaHlqQ3HqbCRspVogGc9Nred5gTDBis4NbXR1eUmqBkZk9uKEmQ+lROXqtODw05slQ4chMiVrP/Yph2dRBMxEI4hsAMFFuxAphNawPoOlxTeK+TyL+ZeBcvFwT1grGAooiF6y5b3EOkELKoRVNrpu06u1z8dl7db3Ww/IhD1JXZ5ojw/a3Yuw9+loFv2AOTkTkdgmC5GCHz+nyGX0ybmOi1ohJPKFjODNuqp+epU0IjrVEd2ItczPLWbTN6FAd8ZjJZ4CQVkMxI+AgLBWG6G4GM5NJ5MxZ5EGpGsWeaQ== shash@shashi"
      }
    ]

    os_disk = {
      disk1 = {
        caching              = "ReadWrite"
        storage_account_type = "Standard_LRS"
      }
    }
    source_image_reference = {
      image1 = {
        publisher = "Canonical"
        offer     = "UbuntuServer"
        sku       = "18.04-LTS"
        version   = "latest"
      }
    }

  }

  vm1 = {
    vm_name                 = "product-vm2"
    rg_name                 = "product-rg"
    network_interface_names = "product-nic1"
    location                = "Central India"
    size                    = "Standard_F2"
    admin_username          = "azureuser"
    network_interface_ids   = []
    admin_ssh_key = [
      {
        username   = "azureuser"
        public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQCxr/Wovw1NSqoeYC9/LfVos1XxRzlXdyUKcmzo7dPDLCWRV5te4y23wUvAs8Oidk4ecKnmFljqVYjsWtOaY9x4Hg15JQzy8N2WQ9DuKSuEndU4bnX5pmT8MjQLZ3MwEellHTQ74QtYz6oHgr1knDEL8aaWQeSEtG55k6VYa1cPk6DQ2XzXzpWBSbTHjWQM6HAHYxard1zcaSU9xZSw+qD3F9iQ5NXCbVpetmFGBov9ySVIsag0a8aDTM33nPGDim7CDrVIOldfaBp+Qm1n7Bs/CRXN87oV6Pcf++35SKULCaCZJSEvaXvoHzD+iD1fv9WgkvSO6JxU0MjcOXs0VfUb9i5Ybcxg8gH1xnB68abkQQQXhKUkvlXBphUGVPHIuwTawciaHlqQ3HqbCRspVogGc9Nred5gTDBis4NbXR1eUmqBkZk9uKEmQ+lROXqtODw05slQ4chMiVrP/Yph2dRBMxEI4hsAMFFuxAphNawPoOlxTeK+TyL+ZeBcvFwT1grGAooiF6y5b3EOkELKoRVNrpu06u1z8dl7db3Ww/IhD1JXZ5ojw/a3Yuw9+loFv2AOTkTkdgmC5GCHz+nyGX0ybmOi1ohJPKFjODNuqp+epU0IjrVEd2ItczPLWbTN6FAd8ZjJZ4CQVkMxI+AgLBWG6G4GM5NJ5MxZ5EGpGsWeaQ== shash@shashi"
      }
    ]

    os_disk = {
      disk1 = {
        caching              = "ReadWrite"
        storage_account_type = "Standard_LRS"
      }
    }
    source_image_reference = {
      image1 = {
        publisher = "Canonical"
        offer     = "UbuntuServer"
        sku       = "18.04-LTS"
        version   = "latest"
      }
    }

  }


}

pips = {
  pip1 = {
    pipe_name         = "dev-pip1"
    location          = "Central India"
    rg_name           = "dev-rg1"
    allocation_method = "Static"
    tags = {
      env = "dev-pip"
    }
  }

  pip2 = {
    pipe_name         = "product-pip1"
    location          = "Central India"
    rg_name           = "product-rg"
    allocation_method = "Static"
    tags = {
      env = "prod-pip"
    }
  }
}

bsns = {
  bsn1 = {
    bsn_name     = "dev-bastion1"
    location     = "Central India"
    rg_name      = "dev-rg1"
    subnet_name  = "AzureBastionSubnet"
    veneted_name = "dev-vented1"
    pipe_name    = "dev-pip1"
    ip_configuration = {
      ipconfig1 = {
        name = "dev-bastion-ipconfig1"
      }
    }
  }

  bsn2 = {
    bsn_name     = "product-bastion1"
    location     = "Central India"
    rg_name      = "product-rg"
    subnet_name  = "AzureBastionSubnet"
    veneted_name = "product-vented1"
    pipe_name    = "product-pip1"
    ip_configuration = {
      ipconfig1 = {
        name = "product-bastion-ipconfig1"
      }
    }
  }
}
