output "id" {
  description = "The ID of the Public IP."
  value       = azurerm_public_ip.this.id
}
output "name" {
  description = "The Name of the Public IP."
  value       = azurerm_public_ip.this.name
}
