managed_identities = {
  "mi1" = {
    name                = "Appgateway-dc-Midentity"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    location            = "centralindia"
    tags = {
      product = "Common"
    }
  }
  "mi2" = {
    name                = "clickhouse-dc-agentpool"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    location            = "centralindia"
    tags = {
      product = "Common"
    }
  }
  "mi3" = {
    name                = "finfactor-dc-aks-agentpool"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    location            = "centralindia"
    tags = {
      product = "Common"
    }
  }
}


