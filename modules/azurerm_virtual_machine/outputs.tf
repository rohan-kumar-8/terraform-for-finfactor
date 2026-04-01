output "id" {
  value = var.os_type == "Linux" ? azurerm_linux_virtual_machine.this[0].id : azurerm_windows_virtual_machine.this[0].id
}
output "nic_id" {
  value = azurerm_network_interface.this.id
}
