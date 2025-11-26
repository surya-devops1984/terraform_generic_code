#-------Resource Group-------------
rgs = {
    rg1 = {
        name      = "surya"
        location    = "central india"
}

     rg2 = {
        name      = "pralay"
        location    = "central india"
}
}

#-------Vnet+Subnet-------------
vnets = {
  "vnet-prod" = {
    name                  = "vnet-prod"
    resource_group_name   = "surya"
    location              = "centralindia"
    address_space         = ["10.1.0.0/16"]

    subnets = [
      {
        name = "subnet-app"
        address_prefixes = ["10.1.1.0/24"]
      },
      {
        name = "subnet-db"
        address_prefixes = ["10.1.2.0/24"]
      }
    ]
  },

  "vnet-dev" = {
    name = "vnet-dev"
    resource_group_name = "pralay"
    location = "centralindia"
    address_space         = ["10.2.0.0/16"]
  }
}

#-------Network Security Group-------------
nsg = {
  nsg1 = {
    name = "surya-nsg"
    location = "central india"
    resource_group_name = "surya"
  }
}
nsg_rule = {
  nsg_rule1 = {
    name        = "surya-nsg-rule"
    access      = "Allow"
    priority    =  100
    direction   = "Inbound"
    destination_port_ranges = ["22"]
    source_address_prefixes = ["*"]
    destination_address_prefixes = ["*"]
    resource_group_name         = "surya"
    network_security_group_name = "surya-nsg"
  }
}

#-------NSG_Subnet Association--------------
subnet_nsg_map = {
  subnet-app     = "surya-nsg"   #Key= subnet name  And Value= Nsg name
}

#-------Public IP-------------
pip = {
  pip1 = {
      name = "surya_pip"
      resource_group_name = "surya"
      location = "central india"
  }
}
#-------Linux VM + NIC-------------
nic = {
  vm1 = {
  name = "surya_nic"
  location = "central india"
  resource_group_name = "surya"
  vnet_name = "vnet-prod"
  nsg_name = "surya-nsg"
  ip_configuration = [
  {
    name = "surya_pip"
    subnet_name = "subnet-app"
  }
  ]
  }
}
vm_linux = {
  vm1 = {
    location            = "central india"
    name                = "myvm1"
    resource_group_name = "surya"
    size                = "Standard_B1s"

    # Required: admin_username
    admin_username = "azureuser"
    admin_password = "Admin@123456"

    # Required: OS Disk (only required fields added)
    os_disk = [
      {
        caching              = "ReadWrite"
        storage_account_type = "Standard_LRS"
         }
    ]
      # Required: source image (use any marketplace image)
    source_image_reference = [
      {
        publisher = "Canonical"
        offer     = "0001-com-ubuntu-server-jammy"
        sku       = "22_04-lts"
        version   = "latest"
      }
    ]
  }
}

