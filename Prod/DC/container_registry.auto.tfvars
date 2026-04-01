container_registries = {
  "acr1" = {
    name                = "finfactorproddcacr01"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    location            = "centralindia"
    sku                 = "Standard"
    admin_enabled       = true
    tags = {
      product = "Common"
    }
  }

}
