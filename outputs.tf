output "resource_group_name" {
  description = "Name of the created resource group."
  value       = azurerm_resource_group.learning.name
}

output "resource_group_id" {
  description = "Azure resource ID of the created resource group."
  value       = azurerm_resource_group.learning.id
}

output "vm_name" {
  description = "Name of the created Linux virtual machine."
  value       = azurerm_linux_virtual_machine.learning.name
}

output "vm_public_ip" {
  description = "Public IP address used to connect to the VM."
  value       = azurerm_public_ip.vm.ip_address
}
