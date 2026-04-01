resource "azurerm_public_ip" "this" {
  count               = var.create_public_ip ? 1 : 0
  name                = var.public_ip_name
  resource_group_name = var.resource_group_name
  location            = var.location
  allocation_method   = var.public_ip_allocation_method
  sku                 = var.public_ip_sku
  tags                = var.tags
  zones               = var.public_ip_zones
}

resource "azurerm_firewall" "this" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location
  sku_name            = var.sku_name
  sku_tier            = var.sku_tier
  tags                = var.tags
  zones               = var.zones
  firewall_policy_id  = var.firewall_policy_id
  dns_proxy_enabled   = var.dns_proxy_enabled
  dns_servers         = length(var.dns_servers) > 0 ? var.dns_servers : null
  threat_intel_mode   = var.threat_intel_mode
  private_ip_ranges   = length(var.private_ip_ranges) > 0 ? var.private_ip_ranges : null

  ip_configuration {
    name                 = "configuration"
    subnet_id            = var.subnet_id
    public_ip_address_id = var.create_public_ip ? azurerm_public_ip.this[0].id : var.public_ip_address_id
  }
}
