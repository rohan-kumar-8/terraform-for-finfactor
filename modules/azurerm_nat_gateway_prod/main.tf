resource "azurerm_public_ip_prefix" "nat_pip_prefix" {
  name                = var.public_ip_prefix_name
  location            = var.location
  resource_group_name = var.resource_group_name
  prefix_length       = 30 # /30 gives 4 usable IPs
  sku                 = "Standard"
  tags                = var.tags
}

resource "azurerm_nat_gateway" "nat_gw" {
  name                    = var.nat_gateway_name
  location                = var.location
  resource_group_name     = var.resource_group_name
  sku_name                = "Standard"
  idle_timeout_in_minutes = 4
  #tags                    = var.tags
}

resource "azurerm_nat_gateway_public_ip_prefix_association" "nat_pip_assoc" {
  nat_gateway_id      = azurerm_nat_gateway.nat_gw.id
  public_ip_prefix_id = azurerm_public_ip_prefix.nat_pip_prefix.id
}

resource "azurerm_subnet_nat_gateway_association" "subnet_assoc" {
  for_each       = var.subnet_ids
  subnet_id      = each.value
  nat_gateway_id = azurerm_nat_gateway.nat_gw.id
}

