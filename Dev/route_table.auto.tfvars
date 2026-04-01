route_tables = {
  "rt1" = {
    name                = "azure-gcp-rt1"
    resource_group_name = "rg-ci-test-01"
    location            = "centralindia"
    routes = [
      {
        name           = "azure-to-gcp"
        address_prefix = "10.0.0.0/12"
        next_hop_type  = "VirtualNetworkGateway"
      }
    ]
    tags = {
      product = "Common"
    }
  }
}
