firewalls = {
  "finfactor-dr-fw-02" = {
    name                = "fw-si-finfactor-dr-02"
    resource_group_name = "rg-si-prod-hub-dr-01"
    location            = "southindia"
    tags = {
      product = "Common"
    }
    sku_name = "AZFW_VNet"
    sku_tier = "Premium"
    zones    = []

    firewall_policy_key = "finfactor-dr-fw-policy-02"

    dns_proxy_enabled = false
    dns_servers       = []
    threat_intel_mode = "Alert"
    private_ip_ranges = []

    # Network
    virtual_network_key = "vnet3"
    subnet_name         = "AzureFirewallSubnet"

    # Public IP
    create_public_ip = false
    public_ip_key    = "pip-fw-si-finfactor-dr-02"
  },



  "finfactor-dr-fw-01" = {
    name                = "fw-si-finfactor-dr-01"
    resource_group_name = "rg-si-prod-hub-dr-01"
    location            = "southindia"
    tags = {
      product = "Common"
    }
    sku_name = "AZFW_VNet"
    sku_tier = "Premium"
    zones    = []

    firewall_policy_key = "finfactor-dr-fw-policy-01"

    dns_proxy_enabled = false
    dns_servers       = []
    threat_intel_mode = "Alert"
    private_ip_ranges = []


    # Network
    virtual_network_key = "vnet2"
    subnet_name         = "AzureFirewallSubnet"

    # Public IP
    create_public_ip = false
    public_ip_key    = "pip-fw-si-finfactor-dr-01"
  }
}
