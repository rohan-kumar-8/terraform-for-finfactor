virtual_networks = {
  "vnet1" = {
    location            = "centralindia"
    resource_group_name = "rg-ci-test-01"
    vnet_name           = "vnet-ci-test-01"
    vnet_address_space  = ["10.0.0.0/12"]

    subnets = {

      aks-2-subnet = {
        address_prefixes  = ["10.0.12.0/22"]
        service_endpoints = ["Microsoft.Storage"]
      }

      aks-3-subnet = {
        address_prefixes  = ["10.0.16.0/22"]
        service_endpoints = ["Microsoft.Storage"]
      }

      snet-ci-dev-aks-01 = {
        address_prefixes  = ["10.0.0.0/22"]
        service_endpoints = ["Microsoft.Storage"]
      }


      snet-ci-dev-mysql-01 = {
        address_prefixes = ["10.0.6.0/24"]
        delegation = {
          name         = "mysql-delegation"
          service_name = "Microsoft.DBforMySQL/flexibleServers"
          actions      = ["Microsoft.Network/virtualNetworks/subnets/join/action"]
        }
      }

      test-jump-snet = {
        address_prefixes  = ["10.0.7.0/24"]
        service_endpoints = ["Microsoft.Storage"]
      }

      finfactor-dev-dmz-snet = {
        address_prefixes = ["10.0.5.0/24"]
        delegation = {
          name         = "mysql-flex-delegation"
          service_name = "Microsoft.DBforMySQL/flexibleServers"
          actions      = ["Microsoft.Network/virtualNetworks/subnets/join/action"]
        }
      }

      finfactor-dev-dmz-snet-02 = {
        address_prefixes  = ["10.0.8.0/24"]
        service_endpoints = ["Microsoft.Storage"]
      }



      #GatewaySubnet = {
      #  address_prefixes = ["10.0.9.64/27"]
      #}


    }

    tags = {
      product = "Common"
    }
  }
}
