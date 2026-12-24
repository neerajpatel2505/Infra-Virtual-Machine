variable "resource_groups" {
  description = "List of resource groups to create"
  type = map(object({
    name     = string
    location = string
  }))
}


variable "virtual_networks" {
  description = "List of virtual networks to create"
  type = map(object({
    name                = string
    address_space       = list(string)
    location            = string
    resource_group_name = string
  }))
}

variable "subnets" {
  description = "List of subnets to create"
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))
}

variable "linux_virtual_machines" {
  description = "Linux virtual machines to create"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    size                = string
    admin_username      = string
    subnet_key          = string
  }))
}

variable "linux_vm_admin_password" {
  description = "Administrator password for the Linux virtual machines"
  type        = string
  sensitive   = true
}

variable "ssh_source_address_prefix" {
  description = "Source IP/CIDR allowed to connect over SSH; defaults to all addresses"
  type        = string
  default     = "*"
}