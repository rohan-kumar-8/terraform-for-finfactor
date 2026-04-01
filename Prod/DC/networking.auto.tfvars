# ==============================================================================
# Virtual Network Configuration
# Defines the Virtual Networks and Subnets for the DC environment.
# ==============================================================================
virtual_networks = {
  "vnet1" = {
    location            = "centralindia"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    vnet_name           = "vnet-ci-finfactor-prod-01"
    vnet_address_space  = ["10.4.0.0/16"]

    subnets = {

      snet-ci-clickhouse-dc-01 = {
        address_prefixes  = ["10.4.13.0/24"]
        service_endpoints = ["Microsoft.Storage"]
      }

      snet-ci-aks-01 = {
        address_prefixes  = ["10.4.0.0/21"]
        service_endpoints = ["Microsoft.Storage"]
      }

      snet-ci-aks-02 = {
        address_prefixes  = ["10.4.16.0/21"]
        service_endpoints = ["Microsoft.Storage"]
      }

      snet-ci-clickhouse-02 = {
        address_prefixes  = ["10.4.24.0/22"]
        service_endpoints = ["Microsoft.Storage"]
      }


      snet-ci-appgw-02 = {
        address_prefixes  = ["10.4.9.16/28"]
        service_endpoints = ["Microsoft.Storage"]
        delegation = {
          name         = "appgw-delegation"
          service_name = "Microsoft.Network/applicationGateways"
          actions      = ["Microsoft.Network/virtualNetworks/subnets/join/action"]
        }
      }

      snet-ci-mysql-flex-01 = {
        address_prefixes = ["10.4.12.0/24"]
        delegation = {
          name         = "mysql-flex-delegation"
          service_name = "Microsoft.DBforMySQL/flexibleServers"
          actions      = ["Microsoft.Network/virtualNetworks/subnets/join/action"]
        }
      }

      #GatewaySubnet = {
      #  address_prefixes = ["10.0.9.64/27"]
      #}
    }
    tags = {
      product     = "Common"
      environment = "Production"
      owner       = "FinFactor"
    }
  }
  "vnet2" = {
    location            = "centralindia"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    vnet_name           = "vnet-ci-finfactor-dc-fw-01"
    vnet_address_space  = ["10.100.240.0/21"]

    subnets = {

      AzureFirewallSubnet = {
        address_prefixes = ["10.100.240.0/26"]
      }

    }
    tags = {
      product = "Common"
    }
  }
  "vnet3" = {
    location            = "centralindia"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    vnet_name           = "vnet-ci-finfactor-prod-fw-01"
    vnet_address_space  = ["10.200.248.0/21"]

    subnets = {

      AzureFirewallSubnet = {
        address_prefixes = ["10.200.255.192/26"]
      }

    }
    tags = {
      product = "Common"
    }
  }
}
