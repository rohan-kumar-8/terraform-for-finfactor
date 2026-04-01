# ==============================================================================
# Virtual Network Configuration
# Defines the Virtual Networks and Subnets for the DR environment.
# ==============================================================================
virtual_networks = {
  "vnet1" = {
    location            = "southindia"
    resource_group_name = "rg-si-prod-hub-dr-01"
    vnet_name           = "vnet-si-finfactor-dr-01"
    vnet_address_space  = ["10.2.0.0/16"]

    subnets = {

      snet-si-clickhouse-dr-01 = {
        address_prefixes  = ["10.2.12.0/24"]
        service_endpoints = ["Microsoft.Storage"]
      }

      snet-si-aks-01 = {
        address_prefixes  = ["10.2.0.0/21"]
        service_endpoints = ["Microsoft.Storage"]
      }

      snet-si-aks-02 = {
        address_prefixes  = ["10.2.16.0/21"]
        service_endpoints = ["Microsoft.Storage"]
      }

      snet-si-clickhouse-dr-02 = {
        address_prefixes  = ["10.2.24.0/22"]
        service_endpoints = ["Microsoft.Storage"]
      }


      snet-si-appgw-02 = {
        address_prefixes  = ["10.2.9.32/27"]
        service_endpoints = []
      }

      snet-si-mysql-flex-01 = {
        address_prefixes = ["10.2.28.0/24"]
        delegation = {
          name         = "mysql-flex-delegation"
          service_name = "Microsoft.DBforMySQL/flexibleServers"
          actions      = ["Microsoft.Network/virtualNetworks/subnets/join/action"]
        }
      }

      #GatewaySubnet = {
      #  address_prefixes = ["10.0.9.64/27"]
      # 

    }
    tags = {
      product     = "Common"
      environment = "Production"
      owner       = "FinFactor"
    }
  }

  "vnet2" = {
    location            = "southindia"
    resource_group_name = "rg-si-prod-hub-dr-01"
    vnet_name           = "vnet-si-finfactor-dr-fw-01"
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
  "vnet3" = {
    location            = "southindia"
    resource_group_name = "rg-si-prod-hub-dr-01"
    vnet_name           = "vnet-si-finfactor-dr-fw-02"
    vnet_address_space  = ["10.248.248.0/21"]

    subnets = {

      AzureFirewallSubnet = {
        address_prefixes = ["10.248.248.192/26"]
      }

    }
    tags = {
      product = "Common"
    }
  }

}
