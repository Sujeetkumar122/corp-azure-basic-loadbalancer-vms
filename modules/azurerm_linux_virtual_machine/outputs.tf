output "vm_ids" {
  description = "Map of Virtual Machine IDs"
  value       = { for k, v in azurerm_linux_virtual_machine.vm : k => v.id }
}
