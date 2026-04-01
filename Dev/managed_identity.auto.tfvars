managed_identities = {
  "mi1" = {
    name                = "cross-subscription-acr-pull"
    resource_group_name = "rg-ci-test-01"
    location            = "centralindia"
    tags = {
      product = "Common"
    }
  },
  "mi2" = {
    name                = "finfactor-dev-ci-mtenant-managed-mi"
    resource_group_name = "rg-ci-test-01"
    location            = "centralindia"
    tags = {
      product = "Common"
    }
  },
  "mi3" = {
    name                = "mysql-test-mi"
    resource_group_name = "rg-ci-test-01"
    location            = "centralindia"
    tags = {
      product = "Common"
    }
  },
  "mi4" = {
    name                = "mysql-test-mi"
    resource_group_name = "rg-ci-test-01"
    location            = "centralindia"
    tags = {
      product = "Common"
    }
  },
}

