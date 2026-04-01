output "id" {
  description = "The ID of the Azure Firewall."
  value       = azurerm_firewall.this.id
}

output "private_ip_address" {
  description = "The private IP address of the Azure Firewall."
  value       = azurerm_firewall.this.ip_configuration[0].private_ip_address
}

output "public_ip_address" {
  description = "The public IP address of the Azure Firewall."
  value       = var.create_public_ip ? azurerm_public_ip.this[0].ip_address : null
}
