output "public_ips" {
  description = "Public IP addresses keyed by virtual machine configuration key"
  value       = { for key, public_ip in azurerm_public_ip.public_ip : key => public_ip.ip_address }
}
