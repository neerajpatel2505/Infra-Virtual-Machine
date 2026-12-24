variable "resource_groups" {
  description = "List of resource groups to create"
  type        = map(object({
    name     = string
    location = string
  }))
}