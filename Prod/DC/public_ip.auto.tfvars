public_ips = {

  "pip-vm-ci-prod-jumpbox-01" = {
    name                = "pip-vm-ci-prod-jumpbox-01"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    location            = "centralindia"
    allocation_method   = "Static"
    sku                 = "Standard"
  }

  "pip-fw-ci-finfactor-dc-01" = {
    name                = "pip-fw-ci-finfactor-dc-01"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    location            = "centralindia"
    allocation_method   = "Static"
    sku                 = "Standard"
    domain_name_label   = "pip-fw-ci-finfactor-dc-01"
    tags = {
      product = "Common"
    }
  }

  "pip-fw-ci-finfactor-prod-01" = {
    name                = "pip-fw-ci-finfactor-prod-01"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    location            = "centralindia"
    allocation_method   = "Static"
    sku                 = "Standard"
    tags = {
      product = "Common"
    }
  }
}

