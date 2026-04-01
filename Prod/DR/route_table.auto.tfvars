route_tables = {
  "rt1" = {
    name                = "clickhouse-dr-rt"
    resource_group_name = "rg-si-prod-hub-dr-01"
    location            = "southindia"
    routes = [
      {
        name           = "clickhouse-dr-route"
        address_prefix = "10.244.0.0/16"
        next_hop_type  = "VnetLocal"
      }
    ]
    tags = {
      product = "Common"
    }
  }
}
