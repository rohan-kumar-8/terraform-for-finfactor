# ==============================================================================
# Production DC Variables
# Defines input variables for the Data Center (DC) environment.
# ==============================================================================

variable "resource_groups" {
  description = "Map of resource groups to create"
  type = map(object({
    name     = string
    location = string
    tags     = optional(map(string))
  }))
}

# ==============================================================================
# Networking Variables
# ==============================================================================
variable "virtual_networks" {
  description = "Map of virtual networks to create"
  type = map(object({
    resource_group_name = string
    location            = string
    vnet_name           = string
    vnet_address_space  = list(string)
    subnets = map(object({
      address_prefixes  = list(string)
      service_endpoints = optional(list(string), [])
      delegation = optional(object({
        name         = string
        service_name = string
        actions      = list(string)
      }))
      nsg_id = optional(string)
    }))
    tags = optional(map(string))
  }))
}

variable "nat_gateways" {
  description = "Map of NAT Gateways to create"
  type = map(object({
    nat_gateway_name      = string
    resource_group_name   = string
    location              = string
    public_ip_prefix_name = string
    subnet_associations   = map(string) # Map of subnet_name => vnet_key
  }))
}

# ==============================================================================
# Core Configuration
# ==============================================================================
variable "subscription_id" {
  description = "Azure Subscription ID"
  type        = string
}

variable "client_id" {
  description = "Azure Client ID"
  type        = string
}

variable "client_secret" {
  description = "Azure Client Secret"
  type        = string
  sensitive   = true
}

variable "tenant_id" {
  description = "Azure Tenant ID"
  type        = string
}

# ==============================================================================
# Security & Firewalls
# ==============================================================================
variable "firewall_policies" {
  description = "Map of Firewall Policy configurations"
  type = map(object({
    name                              = string
    resource_group_name               = string
    location                          = string
    tags                              = optional(map(string))
    sku                               = optional(string, "Standard")
    auto_learn_private_ranges_enabled = optional(bool)
    base_policy_id                    = optional(string)
    private_ip_ranges                 = optional(list(string))
    threat_intelligence_mode          = optional(string)
    intrusion_detection = optional(object({
      mode           = string
      private_ranges = optional(list(string))
    }))
    dns = optional(object({
      proxy_enabled = optional(bool)
      servers       = optional(list(string))
    }))
    rule_collection_groups = optional(list(object({
      name     = string
      priority = number
      application_rule_collections = optional(list(object({
        name     = string
        priority = number
        action   = string
        rules = list(object({
          name              = string
          description       = optional(string)
          source_addresses  = optional(list(string))
          source_ip_groups  = optional(list(string))
          destination_fqdns = optional(list(string))
          destination_urls  = optional(list(string))
          protocols = list(object({
            type = string
            port = number
          }))
          terminate_tls  = optional(bool)
          web_categories = optional(list(string))
        }))
      })), [])
      network_rule_collections = optional(list(object({
        name     = string
        priority = number
        action   = string
        rules = list(object({
          name                  = string
          description           = optional(string)
          protocols             = list(string)
          destination_ports     = list(string)
          source_addresses      = optional(list(string))
          source_ip_groups      = optional(list(string))
          destination_addresses = optional(list(string))
          destination_ip_groups = optional(list(string))
          destination_fqdns     = optional(list(string))
        }))
      })), [])
      nat_rule_collections = optional(list(object({
        name     = string
        priority = number
        action   = string
        rules = list(object({
          name                = string
          description         = optional(string)
          protocols           = list(string)
          source_addresses    = optional(list(string))
          source_ip_groups    = optional(list(string))
          destination_address = optional(string)
          destination_ports   = optional(list(string))
          translated_address  = optional(string)
          translated_port     = number
        }))
      })), [])
    })), [])
  }))
  default = {}
}

# ==============================================================================
# Databases & Storage
# ==============================================================================
variable "mysql_servers" {
  description = "Map of MySQL Flexible Server configurations"
  type = map(object({
    name                         = string
    resource_group_name          = string
    location                     = string
    sku_name                     = string
    mysql_version                = string
    administrator_login          = string
    administrator_password       = string
    backup_retention_days        = optional(number)
    geo_redundant_backup_enabled = optional(bool)
    public_network_access        = optional(string)
    storage = optional(object({
      auto_grow_enabled   = optional(bool)
      io_scaling_enabled  = optional(bool)
      iops                = optional(number)
      size_gb             = optional(number)
      log_on_disk_enabled = optional(bool)
    }))
    delegated_subnet_name                = optional(string)
    vnet_key                             = optional(string)
    vnet_name                            = optional(string)
    vnet_resource_group_name             = optional(string)
    private_dns_zone_name                = optional(string)
    private_dns_zone_resource_group_name = optional(string)
    zone                                 = optional(string)
    tags                                 = optional(map(string))

    create_mode      = optional(string)
    source_server_id = optional(string)

    private_endpoint = optional(object({
      enabled                         = bool
      subnet_name                     = string
      private_dns_zone_ids            = list(string)
      name                            = optional(string)
      private_service_connection_name = optional(string)
    }))
  }))
  default = {}
}


variable "firewalls" {
  description = "Map of Azure Firewall configurations"
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    tags                = optional(map(string))
    sku_name            = optional(string)
    sku_tier            = optional(string)
    zones               = optional(list(string))

    firewall_policy_key = optional(string) # References key in firewall_policies

    dns_proxy_enabled = optional(bool)
    dns_servers       = optional(list(string))
    threat_intel_mode = optional(string)
    private_ip_ranges = optional(list(string))

    # Network
    virtual_network_key = string # To look up subnet (vnet1)
    subnet_name         = string # AzureFirewallSubnet

    # Public IP
    create_public_ip            = optional(bool, false)
    public_ip_name              = optional(string)
    public_ip_sku               = optional(string)
    public_ip_allocation_method = optional(string)
    public_ip_zones             = optional(list(string))
    public_ip_address_id        = optional(string)
    public_ip_key               = optional(string)
  }))
  default = {}
}

variable "managed_identities" {
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    tags                = optional(map(string))
  }))
  default = {}
}

# ==============================================================================
# Compute & Containers
# ==============================================================================
variable "public_ips" {
  description = "Map of Public IP configurations"
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    allocation_method   = optional(string)
    sku                 = optional(string)
    domain_name_label   = optional(string)
    tags                = optional(map(string))
  }))
  default = {}
}

variable "storage_accounts" {
  description = "Map of Storage Account configurations"
  type = map(object({
    name                     = string
    resource_group_name      = string
    location                 = string
    account_tier             = optional(string)
    account_replication_type = optional(string)
    tags                     = optional(map(string))
  }))
  default = {}
}

variable "virtual_machines" {
  description = "Map of Virtual Machine configurations"
  type = map(object({
    name                          = string
    resource_group_name           = string
    location                      = string
    os_type                       = optional(string)
    size                          = string
    admin_username                = string
    admin_password                = optional(string)
    ssh_public_key                = optional(string)
    vnet_name                     = string
    subnet_name                   = string
    vnet_resource_group_name      = optional(string)
    nic_name                      = string
    private_ip_address_allocation = optional(string)
    os_disk = optional(object({
      caching              = string
      storage_account_type = string
      disk_size_gb         = optional(number)
    }))
    source_image_reference = object({
      publisher = string
      offer     = string
      sku       = string
      version   = string
    })
    tags                            = optional(map(string))
    disable_password_authentication = optional(bool)
    enable_public_ip                = optional(bool)
    public_ip_name                  = optional(string)
    network_security_group = optional(object({
      name                = string
      location            = optional(string)
      resource_group_name = optional(string)
      security_rules = list(object({
        name                                       = string
        priority                                   = number
        direction                                  = string
        access                                     = string
        protocol                                   = string
        source_port_range                          = optional(string)
        source_port_ranges                         = optional(list(string))
        destination_port_range                     = optional(string)
        destination_port_ranges                    = optional(list(string))
        source_address_prefix                      = optional(string)
        source_address_prefixes                    = optional(list(string))
        destination_address_prefix                 = optional(string)
        destination_address_prefixes               = optional(list(string))
        description                                = optional(string)
        source_application_security_group_ids      = optional(list(string))
        destination_application_security_group_ids = optional(list(string))
      }))
      tags = optional(map(string))
    }))
  }))
  default = {}
}

variable "networking_resource_group_name" {
  description = "Resource Group for Networking resources"
  type        = string
  default     = null
}

variable "networking_location" {
  description = "Location for Networking resources"
  type        = string
  default     = null
}

variable "tags" {
  type    = map(string)
  default = {}
}

variable "vpn_gateways" {
  description = "Map of VPN Gateway configurations"
  type = map(object({
    gateway_name             = string
    resource_group_name      = string
    location                 = string
    vnet_name                = string
    gateway_subnet_prefix    = string
    public_ip_names          = list(string)
    sku                      = optional(string)
    generation               = optional(string)
    vpn_client_address_space = list(string)
    aad_audience             = string
    aad_issuer               = optional(string)
    aad_tenant               = optional(string)
    tags                     = optional(map(string))

    local_network_gateways = optional(map(object({
      name                = string
      resource_group_name = string
      location            = string
      gateway_address     = string
      address_space       = list(string)
      tags                = optional(map(string))
    })), {})

    connections = optional(map(object({
      name                       = string
      resource_group_name        = string
      location                   = string
      local_network_gateway_name = string
      type                       = string
      shared_key                 = string
      tags                       = optional(map(string))
      ipsec_policy = optional(object({
        dh_group         = string
        ike_encryption   = string
        ike_integrity    = string
        ipsec_encryption = string
        ipsec_integrity  = string
        pfs_group        = string
        sa_datasize      = number
        sa_lifetime      = number
      }))
    })), {})
  }))
  default = {}
}

variable "aks_clusters" {
  description = "Map of AKS Cluster configurations"
  type = map(object({
    name                        = string
    location                    = string
    resource_group_name         = string
    dns_prefix                  = string
    kubernetes_version          = string
    vnet_name                   = string
    aks_subnet_name             = string
    user_assigned_identity_name = string
    node_vm_size                = string
    node_count                  = optional(number)
    enable_auto_scaling         = optional(bool, false)
    min_count                   = optional(number)
    max_count                   = optional(number)
    default_node_pool_max_pods  = optional(number, 30)
    service_cidr                = string
    dns_service_ip              = string
    pod_cidr                    = string
    zones                       = optional(list(string))
    default_node_pool_name      = optional(string)
    additional_node_pools = optional(list(object({
      name                = string
      vm_size             = string
      node_count          = optional(number)
      enable_auto_scaling = optional(bool, false)
      min_count           = optional(number)
      max_count           = optional(number)
      os_disk_size_gb     = optional(number)
      max_pods            = optional(number)
      zones               = optional(list(string))
      mode                = optional(string)
      os_type             = optional(string)
      taints              = optional(list(string))
      labels              = optional(map(string))
    })), [])
    tags = optional(map(string))
  }))
  default = {}
}

# ==============================================================================
# Management & Monitoring
# ==============================================================================
variable "automation_accounts" {
  description = "Map of Automation Account configurations"
  type = map(object({
    name                          = string
    location                      = string
    resource_group_name           = string
    sku_name                      = optional(string)
    public_network_access_enabled = optional(bool)
    identity_type                 = optional(string)
    tags                          = optional(map(string))
  }))
  default = {}
}

variable "container_registries" {
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    sku                 = optional(string)
    admin_enabled       = optional(bool)
    tags                = optional(map(string))
  }))
  default = {}
}

variable "data_factories" {
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    tags                = optional(map(string))
  }))
  default = {}
}

variable "key_vaults" {
  type = map(object({
    name                       = string
    resource_group_name        = string
    location                   = string
    tenant_id                  = string
    sku_name                   = optional(string)
    rbac_authorization_enabled = optional(bool)
    tags                       = optional(map(string))
  }))
  default = {}
}

variable "route_tables" {
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    routes = optional(list(object({
      name                   = string
      address_prefix         = string
      next_hop_type          = string
      next_hop_in_ip_address = optional(string)
    })))
    tags = optional(map(string))
  }))
  default = {}
}

variable "front_door_profiles" {
  type = map(object({
    name                = string
    resource_group_name = string
    sku_name            = optional(string)
    tags                = optional(map(string))
  }))
  default = {}
}

variable "waf_policies" {
  description = "Map of WAF Policy configurations"
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    tags                = optional(map(string))

    custom_rules = optional(list(object({
      name      = string
      priority  = number
      rule_type = string
      action    = string
      enabled   = optional(bool, true)
      match_conditions = list(object({
        match_variables = object({
          variable_name = string
          selector      = optional(string)
        })
        operator           = string
        negation_condition = optional(bool)
        match_values       = list(string)
        transforms         = optional(list(string))
      }))
    })), [])

    managed_rules = object({
      managed_rule_sets = list(object({
        type    = string
        version = string
        rule_group_overrides = optional(list(object({
          rule_group_name = string
          rules = optional(list(object({
            id      = string
            action  = optional(string)
            enabled = optional(bool)
          })), [])
        })), [])
      }))
      exclusions = optional(list(object({
        match_variable          = string
        selector                = string
        selector_match_operator = string
      })), [])
    })

    policy_settings = optional(object({
      enabled                                   = optional(bool, true)
      mode                                      = optional(string, "Prevention")
      request_body_check                        = optional(bool, true)
      file_upload_limit_in_mb                   = optional(number, 100)
      max_request_body_size_in_kb               = optional(number, 128)
      request_body_inspect_limit_in_kb          = optional(number, 128)
      file_upload_enforcement                   = optional(bool, true)
      request_body_enforcement                  = optional(bool, true)
      js_challenge_cookie_expiration_in_minutes = optional(number)
    }))
  }))
  default = {}
}

variable "application_gateways" {
  description = "Map of Application Gateway configurations"
  type = map(object({
    name                              = string
    resource_group_name               = string
    location                          = string
    tags                              = optional(map(string))
    zones                             = optional(list(string))
    vnet_key                          = optional(string)
    enable_http2                      = optional(bool)
    fips_enabled                      = optional(bool)
    firewall_policy_id                = optional(string)
    waf_policy_key                    = optional(string)
    force_firewall_policy_association = optional(bool)

    # Subnet creation variables
    create_subnet                       = optional(bool, false)
    subnet_name                         = optional(string)
    virtual_network_name                = optional(string)
    virtual_network_resource_group_name = optional(string)
    subnet_address_prefixes             = optional(list(string))

    # Public IP creation variables
    create_public_ip            = optional(bool, false)
    public_ip_name              = optional(string)
    public_ip_sku               = optional(string)
    public_ip_allocation_method = optional(string)
    public_ip_zones             = optional(list(string))

    sku = object({
      name     = string
      tier     = string
      capacity = optional(number)
    })

    autoscale_configuration = optional(object({
      min_capacity = number
      max_capacity = optional(number)
    }))

    gateway_ip_configuration = object({
      name      = string
      subnet_id = optional(string)
    })

    frontend_ip_configurations = list(object({
      name                            = string
      subnet_id                       = optional(string)
      private_ip_address              = optional(string)
      public_ip_address_id            = optional(string)
      private_ip_address_allocation   = optional(string)
      private_link_configuration_name = optional(string)
    }))

    frontend_ports = list(object({
      name = string
      port = number
    }))

    backend_address_pools = list(object({
      name         = string
      fqdns        = optional(list(string), [])
      ip_addresses = optional(list(string), [])
    }))

    backend_http_settings = list(object({
      name                                = string
      cookie_based_affinity               = string
      affinity_cookie_name                = optional(string)
      path                                = optional(string)
      port                                = number
      protocol                            = string
      request_timeout                     = number
      probe_name                          = optional(string)
      host_name                           = optional(string)
      pick_host_name_from_backend_address = optional(bool)
      trusted_root_certificate_names      = optional(list(string))
    }))

    http_listeners = list(object({
      name                           = string
      frontend_ip_configuration_name = string
      frontend_port_name             = string
      protocol                       = string
      host_name                      = optional(string)
      host_names                     = optional(list(string))
      require_sni                    = optional(bool)
      ssl_certificate_name           = optional(string)
      firewall_policy_id             = optional(string)
      ssl_profile_name               = optional(string)
    }))

    request_routing_rules = list(object({
      name                        = string
      rule_type                   = string
      http_listener_name          = string
      backend_address_pool_name   = optional(string)
      backend_http_settings_name  = optional(string)
      redirect_configuration_name = optional(string)
      rewrite_rule_set_name       = optional(string)
      url_path_map_name           = optional(string)
      priority                    = number
    }))

    probes = optional(list(object({
      name                                      = string
      protocol                                  = string
      path                                      = string
      host                                      = optional(string)
      interval                                  = number
      timeout                                   = number
      unhealthy_threshold                       = number
      pick_host_name_from_backend_http_settings = optional(bool)
      port                                      = optional(number)
      minimum_servers                           = optional(number)
      match = optional(object({
        body        = optional(string)
        status_code = list(string)
      }))
    })), [])

    identity_key = optional(string)
    identity = optional(object({
      type         = string
      identity_ids = list(string)
    }))

    ssl_certificates = optional(list(object({
      name                = string
      data                = optional(string)
      password            = optional(string)
      key_vault_secret_id = optional(string)
    })), [])

    redirect_configurations = optional(list(object({
      name                 = string
      redirect_type        = string
      target_listener_name = optional(string)
      target_url           = optional(string)
      include_path         = optional(bool)
      include_query_string = optional(bool)
    })), [])

    rewrite_rule_sets = optional(list(object({
      name = string
      rewrite_rules = list(object({
        name          = string
        rule_sequence = number
        conditions = optional(list(object({
          variable    = string
          pattern     = string
          ignore_case = optional(bool)
          negate      = optional(bool)
        })), [])
        request_header_configurations = optional(list(object({
          header_name  = string
          header_value = string
        })), [])
        response_header_configurations = optional(list(object({
          header_name  = string
          header_value = string
        })), [])
        url = optional(object({
          path         = optional(string)
          query_string = optional(string)
          components   = optional(string)
          reroute      = optional(bool)
        }))
      }))
    })), [])

  }))
  default = {}
}

variable "dns_zones" {
  description = "Map of DNS Zones to create"
  type = map(object({
    name                = string
    resource_group_name = string
    tags                = optional(map(string))
    a_records = optional(list(object({
      name    = string
      ttl     = number
      records = list(string)
    })), [])
    cname_records = optional(list(object({
      name   = string
      ttl    = number
      record = string
    })), [])
    mx_records = optional(list(object({
      name = string
      ttl  = number
      records = list(object({
        preference = number
        exchange   = string
      }))
    })), [])
    txt_records = optional(list(object({
      name = string
      ttl  = number
      records = list(object({
        value = string
      }))
    })), [])
  }))
  default = {}
}

variable "traffic_managers" {
  description = "Map of Traffic Manager profiles."
  type = map(object({
    name                   = string
    resource_group_name    = string
    traffic_routing_method = optional(string, "Performance")
    tags                   = optional(map(string))
    dns_config = object({
      relative_name = string
      ttl           = number
    })
    monitor_config = object({
      protocol                     = string
      port                         = number
      path                         = optional(string)
      interval_in_seconds          = optional(number)
      timeout_in_seconds           = optional(number)
      tolerated_number_of_failures = optional(number)
    })
    endpoints = optional(list(object({
      name               = string
      type               = string
      target             = optional(string)
      target_resource_id = optional(string)
      endpoint_status    = optional(string)
      priority           = optional(number)
      weight             = optional(number)
      endpoint_location  = optional(string)
      custom_headers = optional(list(object({
        name  = string
        value = string
      })))
      subnets = optional(list(object({
        first = string
        last  = optional(string)
        scope = optional(number)
      })))
    })), [])
  }))
  default = {}
}

variable "virtual_network_peerings" {
  description = "A map of virtual network peerings to create."
  type = map(object({
    name                         = string
    resource_group_name          = string
    virtual_network_name         = string
    remote_virtual_network_id    = string
    allow_virtual_network_access = optional(bool, true)
    allow_forwarded_traffic      = optional(bool, false)
    allow_gateway_transit        = optional(bool, false)
    use_remote_gateways          = optional(bool, false)
  }))
  default = {}
}

variable "monitor_metric_alerts" {
  description = "Map of Metric Alert configurations"
  type = map(object({
    name                     = string
    resource_group_name      = string
    scopes                   = optional(list(string), [])
    target_resource_key      = optional(string)
    description              = optional(string)
    enabled                  = optional(bool)
    auto_mitigate            = optional(bool)
    frequency                = optional(string)
    window_size              = optional(string)
    severity                 = optional(number)
    target_resource_location = optional(string)
    target_resource_type     = optional(string)
    tags                     = optional(map(string))
    criteria = optional(list(object({
      metric_namespace       = string
      metric_name            = string
      aggregation            = string
      operator               = string
      threshold              = number
      skip_metric_validation = optional(bool)
      dimensions = optional(list(object({
        name     = string
        operator = string
        values   = list(string)
      })))
    })), [])
    application_insights_web_test_location_availability_criteria = optional(list(object({
      web_test_id           = string
      component_id          = string
      failed_location_count = number
    })), [])
    actions = optional(list(object({
      action_group_key   = string
      webhook_properties = optional(map(string))
    })), [])
  }))
  default = {}
}

variable "action_groups" {
  description = "Map of Action Group configurations"
  type = map(object({
    name                = string
    resource_group_name = string
    short_name          = string
    enabled             = optional(bool)
    location            = optional(string)
    tags                = optional(map(string))
    email_receivers = optional(list(object({
      name                    = string
      email_address           = string
      use_common_alert_schema = optional(bool)
    })), [])
    sms_receivers = optional(list(object({
      name         = string
      country_code = string
      phone_number = string
    })), [])
    voice_receivers = optional(list(object({
      name         = string
      country_code = string
      phone_number = string
    })), [])
    webhook_receivers = optional(list(object({
      name                    = string
      service_uri             = string
      use_common_alert_schema = optional(bool)
    })), [])
    arm_role_receivers = optional(list(object({
      name                    = string
      role_id                 = string
      use_common_alert_schema = optional(bool)
    })), [])
    azure_app_push_receivers = optional(list(object({
      name          = string
      email_address = string
    })), [])
    automation_runbook_receivers = optional(list(object({
      name                    = string
      automation_account_id   = string
      runbook_name            = string
      webhook_resource_id     = string
      is_global_runbook       = bool
      service_uri             = string
      use_common_alert_schema = optional(bool)
    })), [])
  }))
  default = {}
}


variable "monitor_activity_log_alerts" {
  description = "Map of Activity Log Alert configurations"
  type = map(object({
    name                = string
    resource_group_name = string
    scopes              = list(string)
    description         = optional(string)
    enabled             = optional(bool, true)
    tags                = optional(map(string), {})
    criteria = object({
      category                = string
      operation_name          = optional(string)
      resource_provider       = optional(string)
      resource_type           = optional(string)
      resource_group          = optional(string)
      resource_id             = optional(string)
      caller                  = optional(string)
      level                   = optional(string)
      levels                  = optional(list(string))
      status                  = optional(string)
      statuses                = optional(list(string))
      sub_status              = optional(string)
      sub_statuses            = optional(list(string))
      recommendation_type     = optional(string)
      recommendation_category = optional(string)
      recommendation_impact   = optional(string)
      resource_health = optional(object({
        current  = optional(list(string))
        previous = optional(list(string))
        reason   = optional(list(string))
      }))
      service_health = optional(object({
        events    = optional(list(string))
        locations = optional(list(string))
        services  = optional(list(string))
      }))
    })

    action = optional(list(object({

      action_group_key   = string
      webhook_properties = optional(map(string), {})
    })), [])
  }))
  default = {}
}

variable "monitor_resource_health_alerts" {
  description = "Map of Resource Health Alert configurations"
  type = map(object({
    name                = string
    resource_group_name = string
    scopes              = list(string)
    description         = optional(string)
    enabled             = optional(bool, true)
    tags                = optional(map(string), {})
    criteria = object({
      category                = string
      operation_name          = optional(string)
      resource_provider       = optional(string)
      resource_type           = optional(string)
      resource_group          = optional(string)
      resource_id             = optional(string)
      caller                  = optional(string)
      level                   = optional(string)
      levels                  = optional(list(string))
      status                  = optional(string)
      statuses                = optional(list(string))
      sub_status              = optional(string)
      sub_statuses            = optional(list(string))
      recommendation_type     = optional(string)
      recommendation_category = optional(string)
      recommendation_impact   = optional(string)
      resource_health = optional(object({
        current  = optional(list(string))
        previous = optional(list(string))
        reason   = optional(list(string))
      }))
      service_health = optional(object({
        events    = optional(list(string))
        locations = optional(list(string))
        services  = optional(list(string))
      }))
    })
    action = optional(list(object({

      action_group_key   = string
      webhook_properties = optional(map(string), {})
    })), [])
  }))
  default = {}
}




variable "monitor_service_health_alerts" {
  description = "Map of Service Health Alert configurations"
  type = map(object({
    name                = string
    resource_group_name = string
    scopes              = list(string)
    description         = optional(string)
    enabled             = optional(bool, true)
    tags                = optional(map(string), {})
    criteria = object({
      category                = string
      operation_name          = optional(string)
      resource_provider       = optional(string)
      resource_type           = optional(string)
      resource_group          = optional(string)
      resource_id             = optional(string)
      caller                  = optional(string)
      level                   = optional(string)
      levels                  = optional(list(string))
      status                  = optional(string)
      statuses                = optional(list(string))
      sub_status              = optional(string)
      sub_statuses            = optional(list(string))
      recommendation_type     = optional(string)
      recommendation_category = optional(string)
      recommendation_impact   = optional(string)
      resource_health = optional(object({
        current  = optional(list(string))
        previous = optional(list(string))
        reason   = optional(list(string))
      }))
    })
  }))
  default = {}
}

variable "monitor_log_alerts" {
  description = "Map of Log Alert configurations"
  type = map(object({
    name                    = string
    resource_group_name     = string
    locations               = string
    scopes                  = optional(list(string), [])
    description             = optional(string)
    enabled                 = optional(bool, true)
    severity                = optional(number)
    evaluation_frequency    = optional(string)
    window_duration         = optional(string)
    auto_mitigation_enabled = optional(bool)
    skip_query_validation   = optional(bool)
    target_resource_types   = optional(list(string))
    tags                    = optional(map(string), {})
    criteria = object({
      query                   = string
      time_aggregation_method = string
      threshold               = number
      operator                = string
      metric_measure_column   = optional(string)
      resource_id_column      = optional(string)
      failing_periods = optional(object({
        minimum_failing_periods_to_trigger_alert = number
        number_of_evaluation_periods             = number
      }))
    })
    action = optional(object({
      action_group_keys = list(string)
      custom_properties = optional(map(string))
    }))
  }))
  default = {}
}

variable "monitor_smart_detector_alerts" {
  description = "Map of Smart Detector Alert configurations"
  type = map(object({
    name                = string
    resource_group_name = string
    target_resource_key = optional(string)
    scope_resource_ids  = list(string)
    severity            = string
    detector_type       = string
    frequency           = string
    description         = optional(string)
    enabled             = optional(bool, true)
    throttling_duration = optional(string)
    tags                = optional(map(string), {})
    action_group = object({
      ids             = list(string)
      email_subject   = optional(string)
      webhook_payload = optional(string)
    })
  }))
  default = {}
}

variable "log_analytics_workspaces" {
  description = "Map of Log Analytics Workspace configurations"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    sku                 = optional(string)
    retention_in_days   = optional(number)
    tags                = optional(map(string))
  }))
  default = {}
}

variable "monitor_workspaces" {
  description = "Map of Azure Monitor Workspace configurations"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    tags                = optional(map(string))
  }))
  default = {}
}

variable "application_insights" {
  description = "Map of Application Insights configurations"
  type = map(object({
    name                                  = string
    location                              = string
    resource_group_name                   = string
    application_type                      = optional(string, "web")
    daily_data_cap_in_gb                  = optional(number, 100)
    daily_data_cap_notifications_disabled = optional(bool, false)
    retention_in_days                     = optional(number, 90)
    sampling_percentage                   = optional(number, 0)
    disable_ip_masking                    = optional(bool, false)
    local_authentication_disabled         = optional(bool, false)
    internet_ingestion_enabled            = optional(bool, true)
    internet_query_enabled                = optional(bool, true)
    force_customer_storage_for_profiler   = optional(bool, false)
    workspace_key                         = string
    tags                                  = optional(map(string))
  }))
  default = {}
}


