module "azurerm_resource_group" {
  source          = "../../modules/azurerm_resource_group"
  resource_groups = var.resource_groups
}


module "azurerm_virtual_network" {
  source           = "../../modules/azurerm_virtual_network"
  virtual_networks = var.virtual_networks
  depends_on       = [module.azurerm_resource_group]
}

module "subnets" {
  source     = "../../modules/azurerm_subnet"
  subnets    = var.subnets
  depends_on = [module.azurerm_virtual_network]
}

module "linux_virtual_machines" {
  source                    = "../../modules/azurerm_linux_virtual_machine"
  linux_virtual_machines    = var.linux_virtual_machines
  subnet_ids                = module.subnets.subnet_ids
  admin_password            = var.linux_vm_admin_password
  ssh_source_address_prefix = var.ssh_source_address_prefix
  depends_on                = [module.subnets]
}