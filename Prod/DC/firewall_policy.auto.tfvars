firewall_policies = {
  "finfactor-dc-fw-policy-01" = {
    name                = "fw-policy-ci-finfactor-dc-01"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    location            = "centralindia"
    tags = {
      product = "Common"
    }
    sku                               = "Premium"
    auto_learn_private_ranges_enabled = false
    base_policy_id                    = null
    private_ip_ranges                 = []
    threat_intelligence_mode          = "Alert"
    intrusion_detection = {
      mode           = "Off"
      private_ranges = []
    }
    rule_collection_groups = [
      {
        name     = "DefaultDnatRuleCollectionGroup"
        priority = 100
        nat_rule_collections = [
          {
            name     = "finfactor-dc-dnat-rule"
            priority = 100
            action   = "Dnat" # DNAT rules typically use Dnat action, checking logic. Usually 'Dnat'.
            rules = [
              {
                name                = "aan-finance"
                protocols           = ["TCP", "UDP"]
                destination_ports   = ["443"]
                source_addresses    = ["13.234.159.3"]
                destination_address = "4.224.48.157"
                translated_address  = "10.4.9.20"
                translated_port     = 443
              },
              {
                name                = "aa-nat-prod"
                protocols           = ["TCP", "UDP"]
                destination_ports   = ["443"]
                source_addresses    = ["103.224.243.218", "34.131.210.160", "34.131.210.161", "34.131.210.162", "34.131.210.163", "34.47.147.160", "34.47.147.161", "34.47.147.162", "34.47.147.163"]
                destination_address = "4.224.48.157"
                translated_address  = "10.4.9.20"
                translated_port     = 443
              },
              {
                name              = "hdfcsme"
                protocols         = ["TCP", "UDP"]
                destination_ports = ["443"]
                source_addresses = [
                  "175.100.161.31",
                  "175.100.161.48",
                  "175.100.161.41",
                  "175.100.161.32",
                  "175.100.161.42",
                  "175.100.161.43",
                  "175.100.161.44",
                  "175.100.161.45",
                  "103.120.107.41",
                  "103.120.107.48",
                  "103.120.107.31",
                  "103.120.107.42",
                  "103.120.107.43",
                  "165.225.106.0/23",
                  "165.225.120.0/23",
                  "136.226.232.0/23",
                  "167.103.2.0/23",
                  "136.226.254.0/23",
                  "165.225.124.0/23",
                  "136.226.230.0/23",
                  "167.103.4.0/23",
                  "165.225.104.0/24",
                  "167.103.88.0/23",
                  "136.226.244.0/23",
                  "136.226.242.0/23",
                  "165.225.122.0/23",
                  "167.103.6.0/23",
                  "167.103.54.0/23",
                  "136.226.252.0/23",
                  "167.103.70.0/23",
                  "167.103.72.0/23",
                  "167.103.74.0/23",
                  "167.103.76.0/23",
                  "167.103.78.0/23",
                  "167.103.18.0/23",
                  "167.103.20.0/23",
                  "167.103.22.0/23",
                  "167.103.24.0/23",
                  "167.103.26.0/23",
                  "167.103.54.0/23",
                  "167.103.88.0/23",
                  "167.103.120.0/23",
                  "167.103.118.0/23",
                  "136.226.250.0/23",
                  "167.103.54.0/23",
                  "167.103.186.0/23",
                  "167.103.188.0/23",
                  "182.156.20.202"
                ]
                destination_address = "4.224.48.157"
                translated_address  = "10.4.9.20"
                translated_port     = 443
              },
              {
                name                = "hdfcsme-02"
                protocols           = ["TCP", "UDP"]
                destination_ports   = ["443"]
                source_addresses    = ["110.224.121.79"]
                destination_address = "4.224.48.157"
                translated_address  = "10.4.9.20"
                translated_port     = 443
              },
            ]
          }
        ]
      },
      {
        name     = "DefaultnetworkRuleCollectionGroup"
        priority = 200 # Increment priority to avoid conflict if needed, or keep 100 if in different groups it's fine.
        network_rule_collections = [
          {
            name     = "finfactor-dc-nw-rule"
            priority = 100
            action   = "Allow"
            rules = [
              {
                name                  = "aan-finance"
                protocols             = ["TCP", "UDP", "ICMP", "Any"]
                destination_ports     = ["443"]
                source_addresses      = ["13.234.159.3"]
                destination_addresses = ["10.4.9.20"]
              },
              {
                name                  = "aa-prod-nat"
                protocols             = ["Any"]
                destination_ports     = ["443"]
                source_addresses      = ["103.224.243.218", "34.131.210.160", "34.131.210.161", "34.131.210.162", "34.131.210.163", "34.47.147.160", "34.47.147.161", "34.47.147.162", "34.47.147.163"]
                destination_addresses = ["10.4.9.20"]
              },
              {
                name              = "hdfcsme"
                protocols         = ["Any"]
                destination_ports = ["443"]
                source_addresses = [
                  "175.100.161.31",
                  "175.100.161.48",
                  "175.100.161.41",
                  "175.100.161.32",
                  "175.100.161.42",
                  "175.100.161.43",
                  "175.100.161.44",
                  "175.100.161.45",
                  "103.120.107.41",
                  "103.120.107.48",
                  "103.120.107.31",
                  "103.120.107.42",
                  "103.120.107.43",
                  "165.225.106.0/23",
                  "165.225.120.0/23",
                  "136.226.232.0/23",
                  "167.103.2.0/23",
                  "136.226.254.0/23",
                  "165.225.124.0/23",
                  "136.226.230.0/23",
                  "167.103.88.0/23",
                  "136.226.244.0/23",
                  "136.226.242.0/23",
                  "165.225.122.0/23",
                  "167.103.6.0/23",
                  "167.103.54.0/23",
                  "136.226.252.0/23",
                  "167.103.70.0/23",
                  "167.103.72.0/23",
                  "167.103.74.0/23",
                  "167.103.76.0/23",
                  "167.103.78.0/23",
                  "167.103.18.0/23",
                  "167.103.20.0/23",
                  "167.103.22.0/23",
                  "167.103.24.0/23",
                  "167.103.26.0/23",
                  "167.103.54.0/23",
                  "167.103.88.0/23",
                  "167.103.120.0/23",
                  "167.103.118.0/23",
                  "136.226.250.0/23",
                  "167.103.54.0/23",
                  "167.103.186.0/23",
                  "167.103.188.0/23",
                  "182.156.20.202"
                ]
                destination_addresses = ["10.4.9.20"]
              },
              {
                name                  = "axis-dashboard"
                protocols             = ["Any"]
                destination_ports     = ["443"]
                source_addresses      = ["110.224.121.79"]
                destination_addresses = ["10.4.9.20"]
              }
            ]
          }
        ]
      }
    ]
  }
  "finfactor-prod-fw-policy-01" = {
    name                = "fw-policy-ci-finfactor-prod-01"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    location            = "centralindia"
    tags = {
      product     = "Common",
      environment = "Production",
      owner       = "Finfactor"
    }
    sku                               = "Premium"
    auto_learn_private_ranges_enabled = false
    base_policy_id                    = null
    private_ip_ranges                 = []
    threat_intelligence_mode          = "Alert"
    intrusion_detection = {
      mode           = "Off"
      private_ranges = []
    }
    rule_collection_groups = [
      {
        name     = "DefaultDnatRuleCollectionGroup"
        priority = 100
        nat_rule_collections = [
          {
            name     = "finfactor-prod-dnat-rule"
            priority = 100
            action   = "Dnat" # DNAT rules typically use Dnat action, checking logic. Usually 'Dnat'.
            rules = [
              {
                name                = "rule-01"
                protocols           = ["TCP", "UDP"]
                destination_ports   = ["443"]
                source_addresses    = ["*"]
                destination_address = "20.198.120.80"
                translated_address  = "10.4.9.20"
                translated_port     = 443
              },
              {
                name                = "rule-02"
                protocols           = ["TCP", "UDP"]
                destination_ports   = ["80"]
                source_addresses    = ["*"]
                destination_address = "20.198.120.80"
                translated_address  = "10.4.9.20"
                translated_port     = 80
              },
              {
                name                = "rule-03"
                protocols           = ["TCP", "UDP"]
                destination_ports   = ["444"]
                source_addresses    = ["115.160.218.59", "103.97.243.43", "223.233.81.123", "182.156.20.202", "59.184.222.145", "223.233.83.73", "52.172.181.127"]
                destination_address = "20.198.120.80"
                translated_address  = "10.4.9.20"
                translated_port     = 444
              },
              {
                name                = "hdfc-sme-dash"
                protocols           = ["TCP", "UDP"]
                destination_ports   = ["50001"]
                source_addresses    = ["175.100.161.31", "175.100.161.48", "175.100.161.41", "175.100.161.32", "175.100.161.42", "175.100.161.43", "175.100.161.44", "175.100.161.45", "103.120.107.41", "103.120.107.48", "103.120.107.31", "103.120.107.42", "103.120.107.43", "165.225.106.0/23", "165.225.120.0/23", "136.226.232.0/23", "167.103.2.0/23", "136.226.254.0/23", "165.225.124.0/23", "136.226.230.0/23", "167.103.4.0/23", "165.225.104.0/24", "167.103.88.0/23", "136.226.244.0/23", "136.226.242.0/23", "165.225.122.0/23", "167.103.6.0/23", "167.103.54.0/23", "136.226.252.0/23", "167.103.70.0/23", "167.103.72.0/23", "167.103.74.0/23", "167.103.76.0/23", "167.103.78.0/23", "167.103.18.0/23", "167.103.20.0/23", "167.103.22.0/23", "167.103.24.0/23", "167.103.26.0/23", "115.160.218.59"]
                destination_address = "20.198.120.80"
                translated_address  = "10.4.9.20"
                translated_port     = 50001
              },
            ]
          }
        ]
      },
      {
        name     = "DefaultnetworkRuleCollectionGroup"
        priority = 200 # Increment priority to avoid conflict if needed, or keep 100 if in different groups it's fine.
        network_rule_collections = [
          {
            name     = "finfactor-prod-nw-rule"
            priority = 100
            action   = "Allow"
            rules = [
              {
                name                  = "rule-01"
                protocols             = ["Any"]
                destination_ports     = ["443", "80"]
                source_addresses      = ["*"]
                destination_addresses = ["10.4.9.20"]
              },
              {
                name                  = "rule-02"
                protocols             = ["Any"]
                destination_ports     = ["444"]
                source_addresses      = ["*"]
                destination_addresses = ["10.4.9.20"]
              },
              {
                name                  = "hdfc-sme-dash"
                protocols             = ["Any"]
                destination_ports     = ["50001"]
                source_addresses      = ["*"]
                destination_addresses = ["10.4.9.36"]
              }
            ]
          }
        ]
      }
    ]
  }
}
