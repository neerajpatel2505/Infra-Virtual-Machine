output "linux_vm_public_ips" {
  description = "Public IP addresses of the Linux virtual machines"
  value       = module.linux_virtual_machines.public_ips
}
