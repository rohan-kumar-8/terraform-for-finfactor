firewalls = {
  "finfactor-dc-fw" = {
    name                = "fw-ci-finfactor-dc-01"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    location            = "centralindia"
    tags = {
      product = "Common"
    }
    sku_name = "AZFW_VNet"
    sku_tier = "Premium"
    zones    = []

    firewall_policy_key = "finfactor-dc-fw-policy-01"

    dns_proxy_enabled = false
    dns_servers       = []
    threat_intel_mode = "Alert"
    private_ip_ranges = []

    # Network
    virtual_network_key = "vnet3"
    subnet_name         = "AzureFirewallSubnet"

    # Public IP
    create_public_ip = false
    public_ip_key    = "pip-fw-ci-finfactor-dc-01"
  },
  "finfactor-prod-fw" = {
    name                = "fw-ci-finfactor-prod-01"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    location            = "centralindia"
    tags = {
      product = "Common"
    }
    sku_name = "AZFW_VNet"
    sku_tier = "Premium"
    zones    = []

    firewall_policy_key = "finfactor-prod-fw-policy-01"

    dns_proxy_enabled = false
    dns_servers       = []
    threat_intel_mode = "Alert"
    private_ip_ranges = []

    # Network
    virtual_network_key = "vnet2"
    subnet_name         = "AzureFirewallSubnet"

    # Public IP
    create_public_ip = false
    public_ip_key    = "pip-fw-ci-finfactor-prod-01"
  }
}
