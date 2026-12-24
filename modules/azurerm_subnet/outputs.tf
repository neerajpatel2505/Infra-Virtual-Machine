output "subnet_ids" {
  description = "Subnet IDs keyed by subnet configuration key"
  value       = { for key, subnet in azurerm_subnet.subnet : key => subnet.id }
}
