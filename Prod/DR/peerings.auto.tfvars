# ==============================================================================
# VNet Peering Configuration
# Defines Virtual Network Peerings (Local and Global/Cross-Region).
# ==============================================================================
virtual_network_peerings = {
  # 1. Connect vnet-si-finfactor-dr-01 to vnet-ci-finfactor-dc-fw-01 (DC Firewall)
  "dr-to-dc-fw" = {
    name                         = "peer-dr-to-dc-fw"
    resource_group_name          = "rg-si-prod-hub-dr-01"
    virtual_network_name         = "vnet-si-finfactor-dr-01"
    remote_virtual_network_id    = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-hub-dc-01/providers/Microsoft.Network/virtualNetworks/vnet-ci-finfactor-dc-fw-01"
    allow_virtual_network_access = true
    allow_forwarded_traffic      = true
  }
  "dc-fw-to-dr" = {
    name                         = "peer-dc-fw-to-dr"
    resource_group_name          = "rg-ci-prod-hub-dc-01"
    virtual_network_name         = "vnet-ci-finfactor-dc-fw-01"
    remote_virtual_network_id    = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-si-prod-hub-dr-01/providers/Microsoft.Network/virtualNetworks/vnet-si-finfactor-dr-01"
    allow_virtual_network_access = true
    allow_forwarded_traffic      = true
  }

  # 2. Connect vnet-si-finfactor-dr-01 to vnet-ci-finfactor-prod-fw-01 (DC Prod Firewall)
  "dr-to-prod-fw" = {
    name                         = "peer-dr-to-prod-fw"
    resource_group_name          = "rg-si-prod-hub-dr-01"
    virtual_network_name         = "vnet-si-finfactor-dr-01"
    remote_virtual_network_id    = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-hub-dc-01/providers/Microsoft.Network/virtualNetworks/vnet-ci-finfactor-prod-fw-01"
    allow_virtual_network_access = true
    allow_forwarded_traffic      = true
  }
  "prod-fw-to-dr" = {
    name                         = "peer-prod-fw-to-dr"
    resource_group_name          = "rg-ci-prod-hub-dc-01"
    virtual_network_name         = "vnet-ci-finfactor-prod-fw-01"
    remote_virtual_network_id    = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-si-prod-hub-dr-01/providers/Microsoft.Network/virtualNetworks/vnet-si-finfactor-dr-01"
    allow_virtual_network_access = true
    allow_forwarded_traffic      = true
  }

  /*
  # 3. Connect vnet-si-finfactor-dc-fw-01 to vnet-si-finfactor-prod-fw-01 (Messed up names - likely unused or needs rename to DR firewalls)
  "dc-fw-to-prod-fw" = {
    name                         = "peer-dc-fw-to-prod-fw"
    resource_group_name          = "rg-si-prod-hub-dr-01"
    virtual_network_name         = "vnet-si-finfactor-dc-fw-01"
    remote_virtual_network_id    = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-si-prod-hub-dc-01/providers/Microsoft.Network/virtualNetworks/vnet-si-finfactor-prod-fw-01"
    allow_virtual_network_access = true
    allow_forwarded_traffic      = true
  }
  "prod-fw-to-dc-fw" = {
    name                         = "peer-prod-fw-to-dc-fw"
    resource_group_name          = "rg-si-prod-hub-dc-01"
    virtual_network_name         = "vnet-si-finfactor-prod-fw-01"
    remote_virtual_network_id    = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-si-prod-hub-dc-01/providers/Microsoft.Network/virtualNetworks/vnet-si-finfactor-dc-fw-01"
    allow_virtual_network_access = true
    allow_forwarded_traffic      = true
  }
  */

  # 4. Cross-Region: vnet-si-finfactor-dr-01 (DR) <-> vnet-ci-finfactor-prod-01 (DC)
  "dr-to-dc-prod" = {
    name                         = "peer-dr-prod-to-dc-prod"
    resource_group_name          = "rg-si-prod-hub-dr-01"
    virtual_network_name         = "vnet-si-finfactor-dr-01"
    remote_virtual_network_id    = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-hub-dc-01/providers/Microsoft.Network/virtualNetworks/vnet-ci-finfactor-prod-01"
    allow_virtual_network_access = true
    allow_forwarded_traffic      = true
    allow_gateway_transit        = false
    use_remote_gateways          = false
  }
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
