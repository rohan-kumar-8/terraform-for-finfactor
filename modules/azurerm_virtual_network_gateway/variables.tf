variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "vnet_name" {
  description = "Existing VNet name"
  type        = string
}

variable "gateway_name" {
  type = string
}

variable "gateway_subnet_prefix" {
  description = "CIDR for GatewaySubnet"
  type        = string
  default     = "10.0.255.0/27"
}

variable "public_ip_names" {
  description = "Public IP names for VPN Gateway"
  type        = list(string)
}

variable "sku" {
  type    = string
  default = "VpnGw2"
}

variable "generation" {
  type    = string
  default = "Generation2"
}

variable "vpn_client_address_space" {
  type = list(string)
}

variable "aad_audience" {
  type = string
}

variable "aad_issuer" {
  type = string
}

variable "aad_tenant" {
  type = string
}

variable "tags" {
  type    = map(string)
  default = {}
}

variable "local_network_gateways" {
  description = "Map of Local Network Gateway configurations"
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    gateway_address     = string
    address_space       = list(string)
    tags                = optional(map(string))
  }))
  default = {}
}

variable "connections" {
  description = "Map of VPN Connection configurations"
  type = map(object({
    name                       = string
    resource_group_name        = string
    location                   = string
    local_network_gateway_name = string
    type                       = string
    shared_key                 = string
    tags                       = optional(map(string))
    ipsec_policy = optional(object({
      dh_group         = string
      ike_encryption   = string
      ike_integrity    = string
      ipsec_encryption = string
      ipsec_integrity  = string
      pfs_group        = string
      sa_datasize      = number
      sa_lifetime      = number
    }))
  }))
  default = {}
}
