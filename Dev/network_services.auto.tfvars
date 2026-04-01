public_ips = {
  "finfactor-dev-nat-pip" = {
    name                = "pip-finfactor-dev-nat"
    resource_group_name = "rg-ci-test-01"
    location            = "centralindia"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
  "sit-jumpbox-ip" = {
    name                = "pip-sit-jumpbox"
    resource_group_name = "rg-ci-test-01"
    location            = "centralindia"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
}

nat_gateways = {
  "nat1" = {
    name                = "nat-finfactor-dev"
    resource_group_name = "rg-ci-test-01"
    location            = "centralindia"
    public_ip_names     = ["pip-finfactor-dev-nat"]
    subnet_names        = ["aks-2-subnet", "aks-3-subnet", "snet-ci-dev-aks-01"]
    vnet_key            = "vnet1"
    vnet_name           = "vnet-ci-test-01"
  }
}
