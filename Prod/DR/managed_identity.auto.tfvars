managed_identities = {
  "mi1" = {
    name                = "Appgateway-dr-Midentity"
    resource_group_name = "rg-si-prod-hub-dr-01"
    location            = "southindia"
    tags = {
      product = "Common"
    }
  }
  "mi2" = {
    name                = "clickhouse-dr-agentpool"
    resource_group_name = "rg-si-prod-hub-dr-01"
    location            = "southindia"
    tags = {
      product = "Common"
    }
  }
  "mi3" = {
    name                = "finfactor-dr-aks-agentpool"
    resource_group_name = "rg-si-prod-hub-dr-01"
    location            = "southindia"
    tags = {
      product = "Common"
    }
  }
}


