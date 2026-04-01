vpn_gateways = {
  "vpn1" = {
    name                  = "finfactor-dr-vpngw"
    resource_group_name   = "rg-si-prod-hub-dr-01"
    location              = "southindia"
    vnet_name             = "vnet-si-finfactor-dr-01"
    gateway_subnet_prefix = "10.2.11.0/24"

    public_ip_names          = ["vpn-pip1"]
    sku                      = "VpnGw2"
    generation               = "Generation2"
    vpn_client_address_space = ["172.16.204.0/24"]
    aad_audience             = "41b23e61-6c1e-4545-b367-cd054e0ed9b4" # Azure Public Cloud
    tags = {
      environment = "dr"
    }

  }
}
