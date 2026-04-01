public_ips = {

  "pip-vm-si-dr-jumpbox-01" = {
    name                = "pip-vm-si-dr-jumpbox-01"
    resource_group_name = "rg-si-prod-hub-dr-01"
    location            = "southindia"
    allocation_method   = "Static"
    sku                 = "Standard"
  }

  "pip-fw-si-finfactor-dr-01" = {
    name                = "pip-fw-si-finfactor-dr-01"
    resource_group_name = "rg-si-prod-hub-dr-01"
    location            = "southindia"
    allocation_method   = "Static"
    sku                 = "Standard"
    tags = {
      product = "Common"
    }
  }

  "pip-fw-si-finfactor-dr-02" = {
    name                = "pip-fw-si-finfactor-dr-02"
    resource_group_name = "rg-si-prod-hub-dr-01"
    location            = "southindia"
    allocation_method   = "Static"
    sku                 = "Standard"
    tags = {
      product = "Common"
    }
  }
}

