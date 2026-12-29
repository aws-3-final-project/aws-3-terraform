output "bastion_name" {
  description = "Azure Bastion 이름"
  value       = azurerm_bastion_host.this.name
}

output "vm_name" {
  description = "관리 VM 이름"
  value       = azurerm_linux_virtual_machine.mgmt.name
}
