# ==============================================================================
# Application Gateway Configuration
# Defines Application Gateways, Listerners, Backends, and Routing Rules.
# ==============================================================================
application_gateways = {
  "appgw-finfactor-dr-01" = {
    name                = "appgw-finfactor-dr-01"
    resource_group_name = "rg-si-prod-hub-dr-01"
    location            = "southindia"
    tags = {
      Environment = "DR"
      Owner       = "Finfactor"
      product     = "Common"
    }
    zones    = []
    vnet_key = "vnet1"

    enable_http2                      = false
    fips_enabled                      = false
    waf_policy_key                    = "finfactor-dc-appgw-waf-policy"
    force_firewall_policy_association = false

    # Subnet creation
    create_subnet                       = false
    subnet_name                         = "snet-si-appgw-02"
    virtual_network_name                = "vnet-si-finfactor-dr-01"
    virtual_network_resource_group_name = "rg-si-prod-hub-dr-01"
    subnet_address_prefixes             = ["10.2.9.32/27"]

    # Public IP creation
    create_public_ip            = true
    public_ip_name              = "pip-appgw-finfactor-dr-01"
    public_ip_sku               = "Standard"
    public_ip_allocation_method = "Static"
    public_ip_zones             = []


    sku = {
      name     = "WAF_v2"
      tier     = "WAF_v2"
      capacity = null
    }

    autoscale_configuration = {
      min_capacity = 2
      max_capacity = 5
    }

    gateway_ip_configuration = {
      name = "appGatewayIpConfig"
      # subnet_id looked up via vnet_key + subnet_name
    }

    frontend_ip_configurations = [
      {
        name                 = "appGwPublicFrontendIpIPv4"
        public_ip_address_id = null # Use created PIP
      },
      {
        name                            = "appGwPrivateFrontendIpIPv4"
        private_ip_address              = "10.2.9.36"
        private_ip_address_allocation   = "Static"
        private_link_configuration_name = null
        public_ip_address_id            = null
        # subnet_id looked up via vnet_key + subnet_name
      }
    ]

    frontend_ports = [
      { name = "fp-80", port = 80 },
      { name = "port_443", port = 443 },
      { name = "port_444", port = 444 }
    ]

    backend_address_pools = [
      { name = "defaultaddresspool", fqdns = [], ip_addresses = ["10.2.0.63"] },
      { name = "dr-backend-pool", fqdns = [], ip_addresses = ["10.2.0.63"] }
    ]

    backend_http_settings = [
      {
        name                                = "dr-backend-setting"
        cookie_based_affinity               = "Disabled"
        affinity_cookie_name                = null
        host_name                           = null
        path                                = null
        pick_host_name_from_backend_address = false
        port                                = 80
        probe_name                          = "dr-health-probe"
        protocol                            = "Http"
        request_timeout                     = 40
        trusted_root_certificate_names      = []
      }
    ]

    http_listeners = [
      {
        name = "fiplive-http", frontend_ip_configuration_name = "appGwPrivateFrontendIpIPv4", frontend_port_name = "fp-80", protocol = "Http", host_name = null, host_names = ["*.fiplive.finfactor.co.in"], require_sni = false, ssl_certificate_name = null, firewall_policy_id = null, ssl_profile_name = null
      },
      {
        name = "fiulive-http", frontend_ip_configuration_name = "appGwPrivateFrontendIpIPv4", frontend_port_name = "fp-80", protocol = "Http", host_name = null, host_names = ["*.fiulive.finfactor.co.in"], require_sni = false, ssl_certificate_name = null, firewall_policy_id = null, ssl_profile_name = null
      },
      {
        name = "tenantadmin-fiu", frontend_ip_configuration_name = "appGwPrivateFrontendIpIPv4", frontend_port_name = "fp-80", protocol = "Http", host_name = null, host_names = ["*.stage.finfactor.co.in"], require_sni = false, ssl_certificate_name = null, firewall_policy_id = null, ssl_profile_name = null
      },
      {
        name = "tools-http", frontend_ip_configuration_name = "appGwPrivateFrontendIpIPv4", frontend_port_name = "fp-80", protocol = "Http", host_name = null, host_names = ["*.tools.finfactor.co.in"], require_sni = false, ssl_certificate_name = null, firewall_policy_id = null, ssl_profile_name = null
      },
      #{
      #  name = "finsentinel_https", frontend_ip_configuration_name = "appGwPrivateFrontendIpIPv4", frontend_port_name = "port_443", protocol = "Https", host_name = null, host_names = ["*.finsentinel.finfactor.co.in"], require_sni = true, ssl_certificate_name = "finsentinel_finfactor_co_in", firewall_policy_id = null, ssl_profile_name = null
      #},
      #{
      #  name = "fiplive-secure", frontend_ip_configuration_name = "appGwPrivateFrontendIpIPv4", frontend_port_name = "port_443", protocol = "Https", host_name = null, host_names = ["*.fiplive.finfactor.co.in"], require_sni = true, ssl_certificate_name = "wildcardcertificate2026", firewall_policy_id = null, ssl_profile_name = null
      #},
      #{
      #  name = "fiulive-secure", frontend_ip_configuration_name = "appGwPrivateFrontendIpIPv4", frontend_port_name = "port_443", protocol = "Https", host_name = null, host_names = ["*.fiulive.finfactor.co.in"], require_sni = true, ssl_certificate_name = "wilcardcertifiactefiulive2026", firewall_policy_id = null, ssl_profile_name = null
      #},
      #{
      #  name = "tools-secure", frontend_ip_configuration_name = "appGwPrivateFrontendIpIPv4", frontend_port_name = "port_443", protocol = "Https", host_name = null, host_names = ["*.tools.finfactor.co.in"], require_sni = true, ssl_certificate_name = "wildcard-tools-finfactor-co-in-nov", firewall_policy_id = null, ssl_profile_name = null
      #},
      #{
      #  name = "fip-secure", frontend_ip_configuration_name = "appGwPrivateFrontendIpIPv4", frontend_port_name = "port_444", protocol = "Https", host_name = null, host_names = ["*.fip.alt-stage.finfactor.co.in"], require_sni = true, ssl_certificate_name = "wildcard-fip-alt-stage-finfactor-co-in", firewall_policy_id = null, ssl_profile_name = null
      #},
      #{
      #  name = "fiu-secure", frontend_ip_configuration_name = "appGwPrivateFrontendIpIPv4", frontend_port_name = "port_444", protocol = "Https", host_name = null, host_names = ["*.fiu.alt-stage.finfactor.co.in"], require_sni = true, ssl_certificate_name = "wildcard-fiu-alt-stage-finfactor-co-in", firewall_policy_id = null, ssl_profile_name = null
      #},
      #{
      #  name = "tenantadmin-fiulive", frontend_ip_configuration_name = "appGwPrivateFrontendIpIPv4", frontend_port_name = "port_444", protocol = "Https", host_name = null, host_names = ["*.stage.finfactor.co.in"], require_sni = true, ssl_certificate_name = "wildcard_stage", firewall_policy_id = null, ssl_profile_name = null
      #},
      {
        name = "finsentinel-http", frontend_ip_configuration_name = "appGwPublicFrontendIpIPv4", frontend_port_name = "fp-80", protocol = "Http", host_name = null, host_names = ["*.finsentinel.finfactor.co.in"], require_sni = false, ssl_certificate_name = null, firewall_policy_id = null, ssl_profile_name = null
      }
    ]

    identity_key = "mi1"

    probes = [
      {
        name                                      = "dr-health-probe"
        protocol                                  = "Http"
        path                                      = "/"
        host                                      = "10.2.0.63"
        interval                                  = 30
        timeout                                   = 30
        unhealthy_threshold                       = 3
        pick_host_name_from_backend_http_settings = false
        match = {
          body        = ""
          status_code = ["200-600"]
        }
      }
    ]

    redirect_configurations = [
      #{
      #  name                 = "finsentinel-http-redir"
      #  redirect_type        = "Permanent"
      #  target_listener_name = "finsentinel_https"
      #  target_url           = null
      #  include_path         = true
      #  include_query_string = true
      #},
      #{
      #  name                 = "fiplive-http"
      #  redirect_type        = "Permanent"
      #  target_listener_name = "fiplive-secure"
      #  target_url           = null
      #  include_path         = true
      #  include_query_string = true
      #},
      #{
      #  name                 = "fiulive-http"
      #  redirect_type        = "Permanent"
      #  target_listener_name = "fiulive-secure"
      #  target_url           = null
      #  include_path         = true
      #  include_query_string = true
      #},
      #{
      #  name                 = "tenantadmin-fiulive-redir"
      #  redirect_type        = "Permanent"
      #  target_listener_name = "tenantadmin-fiulive"
      #  target_url           = null
      #  include_path         = true
      #  include_query_string = true
      #},
      #{
      #  name                 = "tools-http"
      #  redirect_type        = "Permanent"
      #  target_listener_name = "tools-secure"
      #  target_url           = null
      #  include_path         = true
      #  include_query_string = true
      #}
    ]

    request_routing_rules = [
      #{ name = "finsentinel-http-redir", rule_type = "Basic", http_listener_name = "finsentinel-http", backend_address_pool_name = null, backend_http_settings_name = null, redirect_configuration_name = "finsentinel-http-redir", rewrite_rule_set_name = null, url_path_map_name = null, priority = 92 },
      { name = "fiplive-http", rule_type = "Basic", http_listener_name = "fiplive-http", backend_address_pool_name = "dr-backend-pool", backend_http_settings_name = "dr-backend-setting", redirect_configuration_name = null, rewrite_rule_set_name = "Rewriteforfip", url_path_map_name = null, priority = 82 },
      { name = "fiulive-http", rule_type = "Basic", http_listener_name = "fiulive-http", backend_address_pool_name = "dr-backend-pool", backend_http_settings_name = "dr-backend-setting", redirect_configuration_name = null, rewrite_rule_set_name = null, url_path_map_name = null, priority = 83 },
      #{ name = "tenantadmin-fiulive-redir", rule_type = "Basic", http_listener_name = "tenantadmin-fiu", backend_address_pool_name = null, backend_http_settings_name = null, redirect_configuration_name = "tenantadmin-fiulive-redir", rewrite_rule_set_name = null, url_path_map_name = null, priority = 94 },
      #{ name = "tools-http", rule_type = "Basic", http_listener_name = "tools-http", backend_address_pool_name = null, backend_http_settings_name = null, redirect_configuration_name = "tools-http", rewrite_rule_set_name = null, url_path_map_name = null, priority = 85 },
      #{ name = "finsentinel-https", rule_type = "Basic", http_listener_name = "finsentinel_https", backend_address_pool_name = "dr-backend-pool", backend_http_settings_name = "dr-backend-setting", redirect_configuration_name = null, rewrite_rule_set_name = null, url_path_map_name = null, priority = 73 },
      #{ name = "fip-secure-route", rule_type = "Basic", http_listener_name = "fip-secure", backend_address_pool_name = "dr-backend-pool", backend_http_settings_name = "dr-backend-setting", redirect_configuration_name = null, rewrite_rule_set_name = null, url_path_map_name = null, priority = 90 },
      #{ name = "fiplive-secure-route", rule_type = "Basic", http_listener_name = "fiplive-secure", backend_address_pool_name = "dr-backend-pool", backend_http_settings_name = "dr-backend-setting", redirect_configuration_name = null, rewrite_rule_set_name = "secure-redirect", url_path_map_name = null, priority = 80 },
      #{ name = "fiu-secure-route", rule_type = "Basic", http_listener_name = "fiu-secure", backend_address_pool_name = "dr-backend-pool", backend_http_settings_name = "dr-backend-setting", redirect_configuration_name = null, rewrite_rule_set_name = "hsts-header-rule", url_path_map_name = null, priority = 91 },
      #{ name = "fiulive-secure-route", rule_type = "Basic", http_listener_name = "fiulive-secure", backend_address_pool_name = "dr-backend-pool", backend_http_settings_name = "dr-backend-setting", redirect_configuration_name = null, rewrite_rule_set_name = null, url_path_map_name = null, priority = 81 },
      #{ name = "tenantadmin-fiulive", rule_type = "Basic", http_listener_name = "tenantadmin-fiulive", backend_address_pool_name = "dr-backend-pool", backend_http_settings_name = "dr-backend-setting", redirect_configuration_name = null, rewrite_rule_set_name = null, url_path_map_name = null, priority = 93 },
      #{ name = "tools-secure", rule_type = "Basic", http_listener_name = "tools-secure", backend_address_pool_name = "dr-backend-pool", backend_http_settings_name = "dr-backend-setting", redirect_configuration_name = null, rewrite_rule_set_name = null, url_path_map_name = null, priority = 84 }
    ]

    rewrite_rule_sets = [
      {
        name = "Rewriteforfip"
        rewrite_rules = [
          { name = "NewRewrite", rule_sequence = 100, conditions = [{ variable = "http_req_Origin", pattern = "web.fiplive.finfactor.co.in", ignore_case = true, negate = false }], request_header_configurations = [{ header_name = "Origin", header_value = "" }] },
          { name = "NewRewrite", rule_sequence = 100, conditions = [{ variable = "http_req_Origin", pattern = "web-canarabank.fiplive.finfactor.co.in", ignore_case = true, negate = false }], request_header_configurations = [{ header_name = "Origin", header_value = "" }] }
        ]
      },
      {
        name = "secure-redirect"
        rewrite_rules = [
          { name = "NewRewrite", rule_sequence = 100, conditions = [{ variable = "http_req_Origin", pattern = "web.fiplive.finfactor.co.in", ignore_case = true, negate = false }], request_header_configurations = [{ header_name = "Origin", header_value = "" }] },
          { name = "NewRewrite", rule_sequence = 100, conditions = [{ variable = "http_req_Origin", pattern = "web-canarabank.fiplive.finfactor.co.in", ignore_case = true, negate = false }], request_header_configurations = [{ header_name = "Origin", header_value = "" }] }
        ]
      },
      {
        name = "hsts-header-rule"
        rewrite_rules = [
          { name = "hsts-header-rule", rule_sequence = 100, response_header_configurations = [{ header_name = "Strict-Transport-Security", header_value = "max-age=31536000; includeSubDomains" }] },
          { name = "x-xss protection", rule_sequence = 101, response_header_configurations = [{ header_name = "X-XSS-Protection", header_value = "1; mode=block" }] }
        ]
      }
    ]

    ssl_certificates = [
      #{ name = "finsentinel_finfactor_co_in", data = null, password = null, key_vault_secret_id = "https://placeholder-vault.vault.azure.net/secrets/placeholder" },
      #{ name = "wilcardcertifiactefiulive2026", data = null, password = null, key_vault_secret_id = "https://finfactorcertifcatvault.vault.azure.net/secrets/fiulive2026" },
      #{ name = "wildcard-fip-alt-stage-finfactor-co-in", data = null, password = null, key_vault_secret_id = "https://placeholder-vault.vault.azure.net/secrets/placeholder" },
      #{ name = "wildcard-fiplive-finfactor-co-in", data = null, password = null, key_vault_secret_id = "https://finfactorcertifcatvault.vault.azure.net/secrets/fiplivenew" },
      #{ name = "wildcard-fiu-alt-stage-finfactor-co-in", data = null, password = null, key_vault_secret_id = "https://placeholder-vault.vault.azure.net/secrets/placeholder" },
      #{ name = "wildcard-fiulive-finfactor-co-in", data = null, password = null, key_vault_secret_id = "https://finfactorcertifcatvault.vault.azure.net/secrets/fiulivenew" },
      #{ name = "wildcard-tools-finfactor-co-in", data = null, password = null, key_vault_secret_id = "https://placeholder-vault.vault.azure.net/secrets/placeholder" },
      #{ name = "wildcard-tools-finfactor-co-in-nov", data = null, password = null, key_vault_secret_id = "https://placeholder-vault.vault.azure.net/secrets/placeholder" },
      #{ name = "wildcard_stage", data = null, password = null, key_vault_secret_id = "https://placeholder-vault.vault.azure.net/secrets/placeholder" },
      #{ name = "wildcardcertificate2026", data = null, password = null, key_vault_secret_id = "https://finfactorcertifcatvault.vault.azure.net/secrets/fiplive2026" }
    ]
  }
}
