resource_groups = {
  rgs = {
    name     = "prod_rg"
    location = "East US"
  }
}

virtual_networks = {
  vnet1 = {
    name                = "prod_vnet"
    address_space       = ["10.0.0.0/16"]
    location            = "East US"
    resource_group_name = "prod_rg"
  }
}

subnets = {
  subnet1 = {
    name                 = "prod_subnet"
    resource_group_name  = "prod_rg"
    virtual_network_name = "prod_vnet"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

linux_virtual_machines = {
  vm1 = {
    name                = "prod-linux-vm"
    location            = "East US"
    resource_group_name = "prod_rg"
    size                = "Standard_D2s_v4"
    admin_username      = "azureuser"
    subnet_key          = "subnet1"
  }
}