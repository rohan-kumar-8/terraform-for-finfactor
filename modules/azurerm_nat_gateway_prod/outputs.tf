output "nat_gateway_id" {
  value = azurerm_nat_gateway.nat_gw.id
}

output "public_ip_prefix_id" {
  value = azurerm_public_ip_prefix.nat_pip_prefix.id
}
