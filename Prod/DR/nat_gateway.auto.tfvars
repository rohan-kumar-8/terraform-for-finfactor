nat_gateways = {
  "nat-gw-01" = {
    nat_gateway_name      = "nat-si-finfactor-dr-01"
    resource_group_name   = "rg-si-prod-hub-dr-01"
    location              = "southindia"
    public_ip_prefix_name = "pip-prefix-finfactor-dr-01"
    subnet_associations = {
      "snet-si-clickhouse-dr-01" = "vnet1"
      "snet-si-aks-01"           = "vnet1"
      "snet-si-clickhouse-dr-02" = "vnet1"
    }
    tags = {
      product = "Common"
    }
  }

}
