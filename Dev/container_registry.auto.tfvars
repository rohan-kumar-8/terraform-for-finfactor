container_registries = {
  "acr1" = {
    name                = "finfactordev01"
    resource_group_name = "rg-ci-test-01"
    location            = "centralindia"
    sku                 = "Standard"
    admin_enabled       = true
    tags = {
      product = "Common"
    }
  }
}
