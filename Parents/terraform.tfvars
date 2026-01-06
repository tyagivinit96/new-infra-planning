# Azure Resource Group 
sonu = {
  rg_name1 = {
    name     = "rg_noida"
    location = "Japan East"
  }
}

# Azure Storage Account
stg_account_names = {
  stg1 = {
    name                     = "newstgaccountnoida123"
    location                 = "Japan East"
    sonu                     = "rg_noida"
    account_tier             = "Standard"
    account_replication_type = "GRS"
  }
}

# Azure Storage container
containers = {
  cont1 = {
    name                  = "contnoida"
    storage_account_id    = "stg1"
    container_access_type = "private"
  }
}

# Azure Virtual Network (VNet)
vnets = {
  vnet1 = {
    name          = "vnet-noida"
    location      = "Japan East"
    sonu          = "rg_noida"
    address_space = ["10.0.0.0/16"]
    dns_servers   = ["10.0.0.4", "10.0.0.5"]
  }
}

# Azure Subnet 
subnets = {
  subnet1 = {
    name             = "frontend-subnet-noida"
    sonu             = "rg_noida"
    vnets            = "vnet-noida"
    address_prefixes = ["10.0.1.0/24"]
  }
  subnet2 = {
    name             = "backend-subnet-noida"
    sonu             = "rg_noida"
    vnets            = "vnet-noida"
    address_prefixes = ["10.0.2.0/24"]
  }
}



# Azure Network Interface Card (NIC)
nics = {
  nic1 = {
    name     = "frontend-nic-noida"
    location = "Japan East"
    sonu     = "rg_noida"
    ip_configurations = {
      ip1 = {
        name                          = "internal1"
        subnet_id                     = "subnet1"
        private_ip_address_allocation = "Dynamic"
        public_ip_address_id          = "pip1"
      }
    }
  }
  nic2 = {
    name     = "backend-nic-noida"
    location = "Japan East"
    sonu     = "rg_noida"
    ip_configurations = {
      ip2 = {
        name                          = "internal2"
        subnet_id                     = "subnet2"
        private_ip_address_allocation = "Dynamic"
        public_ip_address_id          = "pip2"
      }
    }
  }
}

# Azure Network Security Group (NSG)
nsgs = {
  nsg1 = {
    name     = "frontend-nsg-noida"
    location = "Japan East"
    sonu     = "rg_noida"
    security_rules = {
      rules1 = {
        name                       = "frontend-test123"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "*"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    }
  }
  nsg2 = {
    name     = "backend-nsg-noida"
    location = "Japan East"
    sonu     = "rg_noida"
    security_rules = {
      rules2 = {
        name                       = "backend-test123"
        priority                   = 200
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "*"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    }
  }
}

# Azure Public IP (PIP)
pips = {
  pip1 = {
    name              = "frontend-pip-noida"
    location          = "Japan East"
    sonu              = "rg_noida"
    allocation_method = "Static"
  }
  pip2 = {
    name              = "backend-pip-noida"
    location          = "Japan East"
    sonu              = "rg_noida"
    allocation_method = "Static"
  }
}

# Azure Associations (NSG + Subnet)
associations = {
  association1 = {
    subnet_id                 = "subnet1"
    network_security_group_id = "nsg1"
  }
  association2 = {
    subnet_id                 = "subnet2"
    network_security_group_id = "nsg2"
  }
}

# Azure virtual machine
vms = {
  vm1 = {
    name                            = "frontend-vm-noida"
    sonu                            = "rg_noida"
    location                        = "Japan East"
    size                            = "Standard_D2s_v3"
    admin_username                  = "sonupandit"
    admin_password                  = "india@4245"
    network_interface_ids           = "nic1"
    disable_password_authentication = "false"
    caching                         = "ReadWrite"
    storage_account_type            = "Standard_LRS"
    publisher                       = "Canonical"
    offer                           = "0001-com-ubuntu-server-jammy"
    sku                             = "22_04-lts"
    version                         = "latest"
  }
  vm2 = {
    name                            = "backend-vm-noida"
    sonu                            = "rg_noida"
    location                        = "Japan East"
    size                            = "Standard_D2s_v3"
    admin_username                  = "sonusharma"
    admin_password                  = "india@7875"
    network_interface_ids           = "nic2"
    disable_password_authentication = "false"
    caching                         = "ReadWrite"
    storage_account_type            = "Standard_LRS"
    publisher                       = "Canonical"
    offer                           = "0001-com-ubuntu-server-jammy"
    sku                             = "22_04-lts"
    version                         = "latest"
  }
}
