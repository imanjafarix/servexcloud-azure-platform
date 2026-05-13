output "resource_group_name" {
  description = "Name of the resource group containing the demo workload."
  value       = azurerm_resource_group.this.name
}

output "vnet_name" {
  description = "Name of the virtual network."
  value       = module.spoke.vnet_name
}

output "vm_name" {
  description = "Name of the demo virtual machine."
  value       = module.demo_vm.vm_name
}

output "vm_private_ip" {
  description = "Private IP address of the demo VM."
  value       = module.demo_vm.private_ip_address
}