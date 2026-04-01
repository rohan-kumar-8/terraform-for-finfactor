output "id" {
  description = "The ID of the Application Gateway."
  value       = azurerm_application_gateway.this.id
}

output "name" {
  description = "The Name of the Application Gateway."
  value       = azurerm_application_gateway.this.name
}

output "frontend_ip_configuration" {
  description = "The Frontend IP Configurations of the Application Gateway."
  value       = azurerm_application_gateway.this.frontend_ip_configuration
}

output "backend_address_pool" {
  description = "The Backend Address Pools of the Application Gateway."
  value       = azurerm_application_gateway.this.backend_address_pool
}

output "subnet_id" {
  description = "The ID of the Subnet if created."
  value       = var.create_subnet ? azurerm_subnet.this[0].id : null
}

output "public_ip_id" {
  description = "The ID of the Public IP if created."
  value       = var.create_public_ip ? azurerm_public_ip.this[0].id : null
}

output "public_ip_address" {
  description = "The IP address of the Public IP if created."
  value       = var.create_public_ip ? azurerm_public_ip.this[0].ip_address : null
}
