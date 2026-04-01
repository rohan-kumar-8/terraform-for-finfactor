vpn_gateways = {
  "vpn1" = {
    gateway_name          = "S2S-Axis-GW"
    location              = "centralindia"
    resource_group_name   = "rg-ci-prod-hub-dc-01"
    vnet_name             = "vnet-ci-finfactor-prod-01"
    gateway_subnet_prefix = "10.4.255.0/27"
    sku                   = "VpnGw2"
    generation            = "Generation2"

    # Public IPs for active-active configuration
    public_ip_names = [
      "vpn-s2s-1",
      "vpn-s2s-2",
      "FTPLGW-IP"
    ]

    # VPN Client Configuration
    vpn_client_address_space = ["172.16.0.0/24"]
    aad_audience             = "41b23e61-6c1e-4545-b367-cd054e0ed4b4"
    aad_issuer               = "https://sts.windows.net/cfd82fcf-50e2-4a91-a35d-e6e29a136416/"
    aad_tenant               = "https://login.microsoftonline.com/cfd82fcf-50e2-4a91-a35d-e6e29a136416/"

    tags = {
      product = "Common"
    }

    # Local Network Gateway (On-premises)
    local_network_gateways = {
      "PaloAltoLocalGateway" = {
        name                = "PaloAltoLocalGateway"
        resource_group_name = "rg-ci-prod-hub-dc-01"
        location            = "centralindia"
        gateway_address     = "103.208.250.2"
        address_space = [
          "172.16.254.145/32",
          "172.16.254.147/32",
          "172.29.8.132/30",
          "172.29.9.135/32",
          "172.16.244.25/32",
          "172.16.244.27/32",
          "172.16.243.195/32",
          "172.29.12.18/32",
          "10.0.0.0/8",
          "172.0.0.0/8",
          "172.16.102.30/32"
        ]
        tags = {
          product = "Common"
        }
      }
    }

    #     VPN Connections
    connections = {
      "Axis-IPSEC-Tunneling" = {
        name                       = "Axis-IPSEC-Tunneling"
        resource_group_name        = "rg-ci-prod-hub-dc-01"
        location                   = "centralindia"
        local_network_gateway_name = "PaloAltoLocalGateway"
        type                       = "IPsec"
        shared_key                 = "your-shared-key-here" # Update with actual shared key
        tags = {
          product = "Common"
        }
        ipsec_policy = {
          dh_group         = "DHGroup14"
          ike_encryption   = "AES256"
          ike_integrity    = "SHA256"
          ipsec_encryption = "AES256"
          ipsec_integrity  = "SHA256"
          pfs_group        = "PFS2048"
          sa_datasize      = 1200
          sa_lifetime      = 3600
        }
      }
    }
  }
}
