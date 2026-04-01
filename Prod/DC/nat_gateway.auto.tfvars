nat_gateways = {
  "nat-gw-01" = {
    nat_gateway_name      = "nat-ci-prod-01"
    resource_group_name   = "rg-ci-prod-hub-dc-01"
    location              = "centralindia"
    public_ip_prefix_name = "pip-prefix-finfactor-dc-01"
    subnet_associations = {
      "snet-ci-clickhouse-dc-01" = "vnet1"
      "snet-ci-aks-01"           = "vnet1"
      "snet-ci-aks-02"           = "vnet1"
      "snet-ci-clickhouse-02"    = "vnet1"
    }
    tags = {
      product     = "Common"
      environment = "Production"
      owner       = "FinFactor"
    }
  }
}
