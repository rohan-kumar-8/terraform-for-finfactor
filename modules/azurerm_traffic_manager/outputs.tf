output "id" {
  description = "The ID of the Traffic Manager Profile."
  value       = azurerm_traffic_manager_profile.this.id
}

output "fqdn" {
  description = "The FQDN of the created Traffic Manager Profile."
  value       = azurerm_traffic_manager_profile.this.fqdn
}
