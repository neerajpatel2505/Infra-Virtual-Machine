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

variable "subnet_ids" {
  description = "Subnet IDs keyed by the subnet configuration key"
  type        = map(string)
}

variable "admin_password" {
  description = "Administrator password for the Linux virtual machines"
  type        = string
  sensitive   = true
}

variable "ssh_source_address_prefix" {
  description = "Source IP/CIDR allowed to connect over SSH"
  type        = string
  default     = "*"
}
