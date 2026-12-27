resource_groups = {
  rgs = {
    name     = "dev_rg"
    location = "East US"
  }
}

virtual_networks = {
  vnet1 = {
    name                = "dev_vnet"
    address_space       = ["10.0.0.0/16"]
    location            = "East US"
    resource_group_name = "dev_rg"
  }
}

subnets = {
  subnet1 = {
    name                 = "dev_subnet"
    resource_group_name  = "dev_rg"
    virtual_network_name = "dev_vnet"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

linux_virtual_machines = {
  vm1 = {
    name                = "dev-linux-vm"
    location            = "East US"
    resource_group_name = "dev_rg"
    size                = "Standard_D2s_v4"
    admin_username      = "azureuser"
    subnet_key          = "subnet1"
  }
}

linux_vm_admin_password = "azure@486889"