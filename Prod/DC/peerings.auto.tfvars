# ==============================================================================
# VNet Peering Configuration
# Defines Virtual Network Peerings (Local and Global/Cross-Region).
# ==============================================================================
virtual_network_peerings = {
  # 1. Connect vnet-ci-finfactor-prod-01 to vnet-ci-finfactor-dc-fw-01
  "prod-to-dc-fw" = {
    name                         = "peer-prod-to-dc-fw"
    resource_group_name          = "rg-ci-prod-hub-dc-01"
    virtual_network_name         = "vnet-ci-finfactor-prod-01"
    remote_virtual_network_id    = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-hub-dc-01/providers/Microsoft.Network/virtualNetworks/vnet-ci-finfactor-dc-fw-01"
    allow_virtual_network_access = true
    allow_forwarded_traffic      = true
  }
  "dc-fw-to-prod" = {
    name                         = "peer-dc-fw-to-prod"
    resource_group_name          = "rg-ci-prod-hub-dc-01"
    virtual_network_name         = "vnet-ci-finfactor-dc-fw-01"
    remote_virtual_network_id    = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-hub-dc-01/providers/Microsoft.Network/virtualNetworks/vnet-ci-finfactor-prod-01"
    allow_virtual_network_access = true
    allow_forwarded_traffic      = true
  }

  # 2. Connect vnet-ci-finfactor-prod-01 to vnet-ci-finfactor-prod-fw-01
  "prod-to-prod-fw" = {
    name                         = "peer-prod-to-prod-fw"
    resource_group_name          = "rg-ci-prod-hub-dc-01"
    virtual_network_name         = "vnet-ci-finfactor-prod-01"
    remote_virtual_network_id    = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-hub-dc-01/providers/Microsoft.Network/virtualNetworks/vnet-ci-finfactor-prod-fw-01"
    allow_virtual_network_access = true
    allow_forwarded_traffic      = true
  }
  "prod-fw-to-prod" = {
    name                         = "peer-prod-fw-to-prod"
    resource_group_name          = "rg-ci-prod-hub-dc-01"
    virtual_network_name         = "vnet-ci-finfactor-prod-fw-01"
    remote_virtual_network_id    = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-hub-dc-01/providers/Microsoft.Network/virtualNetworks/vnet-ci-finfactor-prod-01"
    allow_virtual_network_access = true
    allow_forwarded_traffic      = true
  }

  # 3. Connect vnet-ci-finfactor-dc-fw-01 to vnet-ci-finfactor-prod-fw-01 (Mesh)
  "dc-fw-to-prod-fw" = {
    name                         = "peer-dc-fw-to-prod-fw"
    resource_group_name          = "rg-ci-prod-hub-dc-01"
    virtual_network_name         = "vnet-ci-finfactor-dc-fw-01"
    remote_virtual_network_id    = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-hub-dc-01/providers/Microsoft.Network/virtualNetworks/vnet-ci-finfactor-prod-fw-01"
    allow_virtual_network_access = true
    allow_forwarded_traffic      = true
  }
  "prod-fw-to-dc-fw" = {
    name                         = "peer-prod-fw-to-dc-fw"
    resource_group_name          = "rg-ci-prod-hub-dc-01"
    virtual_network_name         = "vnet-ci-finfactor-prod-fw-01"
    remote_virtual_network_id    = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-hub-dc-01/providers/Microsoft.Network/virtualNetworks/vnet-ci-finfactor-dc-fw-01"
    allow_virtual_network_access = true
    allow_forwarded_traffic      = true
  }

  # 4. Cross-Region: vnet-ci-finfactor-prod-01 (DC) <-> vnet-si-finfactor-dr-01 (DR)
  "dc-to-dr" = {
    name                         = "peer-dc-prod-to-dr-prod"
    resource_group_name          = "rg-ci-prod-hub-dc-01"
    virtual_network_name         = "vnet-ci-finfactor-prod-01"
    remote_virtual_network_id    = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-si-prod-hub-dr-01/providers/Microsoft.Network/virtualNetworks/vnet-si-finfactor-dr-01"
    allow_virtual_network_access = true
    allow_forwarded_traffic      = true
    allow_gateway_transit        = false
    use_remote_gateways          = false
  }
}
