output "id" {
  description = "The ID of the DNS Zone."
  value       = azurerm_dns_zone.this.id
}

output "name_servers" {
  description = "The name servers of the DNS Zone."
  value       = azurerm_dns_zone.this.name_servers
}
