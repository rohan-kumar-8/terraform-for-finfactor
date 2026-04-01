data "azurerm_virtual_network" "vnet" {
  name                = var.vnet_name
  resource_group_name = var.resource_group_name
}
resource "azurerm_subnet" "gateway" {
  name                 = "GatewaySubnet"
  resource_group_name  = var.resource_group_name
  virtual_network_name = data.azurerm_virtual_network.vnet.name
  address_prefixes     = [var.gateway_subnet_prefix]
}
resource "azurerm_public_ip" "vpn" {
  for_each = toset(var.public_ip_names)

  name                = each.value
  location            = var.location
  resource_group_name = var.resource_group_name

  allocation_method = "Static"
  sku               = "Standard"

  tags = var.tags
}
resource "azurerm_virtual_network_gateway" "this" {
  name                = var.gateway_name
  location            = var.location
  resource_group_name = var.resource_group_name

  type       = "Vpn"
  vpn_type   = "RouteBased"
  sku        = var.sku
  generation = var.generation

  active_active = length(var.public_ip_names) > 1
  enable_bgp    = false

  tags = var.tags

  dynamic "ip_configuration" {
    for_each = azurerm_public_ip.vpn
    content {
      name                          = ip_configuration.key
      subnet_id                     = azurerm_subnet.gateway.id
      public_ip_address_id          = ip_configuration.value.id
      private_ip_address_allocation = "Dynamic"
    }
  }

  bgp_settings {
    asn         = 65515
    peer_weight = 0
  }

  vpn_client_configuration {
    address_space        = var.vpn_client_address_space
    vpn_auth_types       = ["AAD"]
    vpn_client_protocols = ["OpenVPN"]

    aad_audience = var.aad_audience
    aad_issuer   = var.aad_issuer
    aad_tenant   = var.aad_tenant
  }
}

resource "azurerm_local_network_gateway" "this" {
  for_each = var.local_network_gateways

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  gateway_address     = each.value.gateway_address
  address_space       = each.value.address_space
  tags                = each.value.tags
}

resource "azurerm_virtual_network_gateway_connection" "this" {
  for_each = var.connections

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  type                       = each.value.type
  virtual_network_gateway_id = azurerm_virtual_network_gateway.this.id
  local_network_gateway_id   = azurerm_local_network_gateway.this[each.value.local_network_gateway_name].id

  shared_key = each.value.shared_key

  tags = each.value.tags

  dynamic "ipsec_policy" {
    for_each = each.value.ipsec_policy != null ? [each.value.ipsec_policy] : []
    content {
      dh_group         = ipsec_policy.value.dh_group
      ike_encryption   = ipsec_policy.value.ike_encryption
      ike_integrity    = ipsec_policy.value.ike_integrity
      ipsec_encryption = ipsec_policy.value.ipsec_encryption
      ipsec_integrity  = ipsec_policy.value.ipsec_integrity
      pfs_group        = ipsec_policy.value.pfs_group
      sa_datasize      = ipsec_policy.value.sa_datasize
      sa_lifetime      = ipsec_policy.value.sa_lifetime
    }
  }
}
