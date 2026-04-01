route_tables = {
  "rt1" = {
    name                = "clickhouse-dc-rt"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    location            = "centralindia"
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
