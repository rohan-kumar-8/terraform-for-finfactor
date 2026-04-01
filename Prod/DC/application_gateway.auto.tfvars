
application_gateways = {
  "finfactor-dc-appgw" = {
    name                = "appgw-finfactor-dc-01"
    resource_group_name = "rg-ci-prod-hub-dc-01"
    location            = "centralindia"
    tags = {
      product = "Common"
    }
    zones    = ["1", "2", "3"]
    vnet_key = "vnet1"

    enable_http2                      = false
    fips_enabled                      = false
    firewall_policy_id                = null
    waf_policy_key                    = "finfactor-dc-appgw-waf-policy"
    force_firewall_policy_association = false

    # Subnet creation
    create_subnet                       = false
    subnet_name                         = "snet-ci-appgw-02"
    virtual_network_name                = "vnet-ci-finfactor-prod-01"
    virtual_network_resource_group_name = "rg-ci-prod-hub-dc-01"
    subnet_address_prefixes             = ["10.4.9.16/28"]

    # Public IP creation
    create_public_ip            = true
    public_ip_name              = "pip-finfactor-dc-appgw-01"
    public_ip_sku               = "Standard"
    public_ip_allocation_method = "Static"
    public_ip_zones             = ["1", "2", "3"]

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
        private_ip_address              = "10.4.9.20"
        private_ip_address_allocation   = "Static"
        private_link_configuration_name = null
        public_ip_address_id            = null
        # subnet_id looked up via vnet_key + subnet_name
      }
    ]

    frontend_ports = [
      { name = "port_443", port = 443 },
      { name = "port_444", port = 444 },
      { name = "port_80", port = 80 }
    ]

    backend_address_pools = [
      { name = "404-backend-pool", fqdns = [], ip_addresses = [] },
      { name = "clickhouse-backend", fqdns = [], ip_addresses = ["10.4.25.109"] },
      { name = "dc-backend", fqdns = [], ip_addresses = ["10.4.16.13"] },
      { name = "posthog-backend", fqdns = [], ip_addresses = ["10.4.25.109"] }
    ]

    backend_http_settings = [
      {
        name                                = "dc-be-setting"
        cookie_based_affinity               = "Disabled"
        affinity_cookie_name                = null
        host_name                           = null
        path                                = null
        pick_host_name_from_backend_address = false
        port                                = 80
        probe_name                          = "dc-hp"
        protocol                            = "Http"
        request_timeout                     = 40
        trusted_root_certificate_names      = []
      }
    ]

    http_listeners = [
      # HTTPS Listeners commented out
      /*
      {
        name = "finsentinel_https", frontend_ip_configuration_name = "appGwPrivateFrontendIpIPv4", frontend_port_name = "port_443", protocol = "Https", host_names = ["*.finsentinel.finfactor.co.in"], require_sni = true, ssl_certificate_name = "finsentinel_finfactor_co_in", firewall_policy_id = null, ssl_profile_name = null
      },
      {
        name = "fiplive-https", frontend_ip_configuration_name = "appGwPrivateFrontendIpIPv4", frontend_port_name = "port_443", protocol = "Https", host_names = ["*.fiplive.finfactor.co.in"], require_sni = true, ssl_certificate_name = "wildcard_fiplive_finfactor_co_in_july2025", firewall_policy_id = null, ssl_profile_name = null
      },
      {
        name = "fiulive-https", frontend_ip_configuration_name = "appGwPrivateFrontendIpIPv4", frontend_port_name = "port_443", protocol = "Https", host_names = ["*.fiulive.finfactor.co.in"], require_sni = true, ssl_certificate_name = "wildcard_fiulive_finfactor_co_in_july2025", firewall_policy_id = null, ssl_profile_name = null
      },
      {
        name = "finswitch-https", frontend_ip_configuration_name = "appGwPrivateFrontendIpIPv4", frontend_port_name = "port_443", protocol = "Https", host_names = ["*.fswlive.finfactor.co.in"], require_sni = true, ssl_certificate_name = "fswlive_finfactor_co_in", firewall_policy_id = null, ssl_profile_name = null
      },
      {
        name = "tools-https", frontend_ip_configuration_name = "appGwPrivateFrontendIpIPv4", frontend_port_name = "port_443", protocol = "Https", host_names = ["*.tools.finfactor.co.in"], require_sni = true, ssl_certificate_name = "wildcard_tools", firewall_policy_id = null, ssl_profile_name = null
      },
      {
        name = "clickhouse-https", frontend_ip_configuration_name = "appGwPrivateFrontendIpIPv4", frontend_port_name = "port_443", protocol = "Https", host_names = ["clickhouse.tools.finfactor.co.in"], require_sni = true, ssl_certificate_name = "wildcard_tools", firewall_policy_id = null, ssl_profile_name = null
      },
      {
        name = "posthog-https", frontend_ip_configuration_name = "appGwPrivateFrontendIpIPv4", frontend_port_name = "port_443", protocol = "Https", host_name = "posthog.tools.finfactor.co.in", host_names = [], require_sni = true, ssl_certificate_name = "wildcard_tools", firewall_policy_id = null, ssl_profile_name = null
      },
      {
        name = "tenantadmin-fiulive", frontend_ip_configuration_name = "appGwPrivateFrontendIpIPv4", frontend_port_name = "port_444", protocol = "Https", host_names = ["*.stage.finfactor.co.in"], require_sni = true, ssl_certificate_name = "wildcard_stage", firewall_policy_id = null, ssl_profile_name = null
      },
      */
      {
        name = "fiplive-http", frontend_ip_configuration_name = "appGwPrivateFrontendIpIPv4", frontend_port_name = "port_80", protocol = "Http", host_names = ["*.fiplive.finfactor.co.in"], require_sni = false, ssl_certificate_name = null, firewall_policy_id = null, ssl_profile_name = null
      },
      {
        name = "fiulive-http", frontend_ip_configuration_name = "appGwPrivateFrontendIpIPv4", frontend_port_name = "port_80", protocol = "Http", host_names = ["*.fiulive.finfactor.co.in"], require_sni = false, ssl_certificate_name = null, firewall_policy_id = null, ssl_profile_name = null
      },
      {
        name = "finswitch-http", frontend_ip_configuration_name = "appGwPrivateFrontendIpIPv4", frontend_port_name = "port_80", protocol = "Http", host_names = ["*.fswlive.finfactor.co.in"], require_sni = false, ssl_certificate_name = null, firewall_policy_id = null, ssl_profile_name = null
      },
      {
        name = "tenantadmin-fiu", frontend_ip_configuration_name = "appGwPrivateFrontendIpIPv4", frontend_port_name = "port_80", protocol = "Http", host_names = ["*.stage.finfactor.co.in"], require_sni = false, ssl_certificate_name = null, firewall_policy_id = null, ssl_profile_name = null
      },
      {
        name = "tools-http", frontend_ip_configuration_name = "appGwPrivateFrontendIpIPv4", frontend_port_name = "port_80", protocol = "Http", host_names = ["*.tools.finfactor.co.in"], require_sni = false, ssl_certificate_name = null, firewall_policy_id = null, ssl_profile_name = null
      },
      {
        name = "finsentinel-http", frontend_ip_configuration_name = "appGwPublicFrontendIpIPv4", frontend_port_name = "port_80", protocol = "Http", host_names = ["*.finsentinel.finfactor.co.in"], require_sni = false, ssl_certificate_name = null, firewall_policy_id = null, ssl_profile_name = null
      }
    ]

    redirect_configurations = []

    request_routing_rules = [
      { name = "finsentinel-http-redir", rule_type = "Basic", http_listener_name = "finsentinel-http", backend_address_pool_name = "dc-backend", backend_http_settings_name = "dc-be-setting", priority = 90 },
      { name = "fiplive-http-redir", rule_type = "Basic", http_listener_name = "fiplive-http", backend_address_pool_name = "dc-backend", backend_http_settings_name = "dc-be-setting", priority = 88 },
      { name = "fiulive-http-redir", rule_type = "Basic", http_listener_name = "fiulive-http", backend_address_pool_name = "dc-backend", backend_http_settings_name = "dc-be-setting", priority = 87 },
      { name = "tenantadmin-fiulive-redir", rule_type = "Basic", http_listener_name = "tenantadmin-fiu", backend_address_pool_name = "dc-backend", backend_http_settings_name = "dc-be-setting", priority = 92 },
      { name = "tools-http-redir", rule_type = "Basic", http_listener_name = "tools-http", backend_address_pool_name = "dc-backend", backend_http_settings_name = "dc-be-setting", priority = 89 },
      /* HTTPS Rules Commented Out
      { name = "finsentinel-https", rule_type = "Basic", http_listener_name = "finsentinel_https", backend_address_pool_name = "dc-backend", backend_http_settings_name = "dc-be-setting", priority = 73 },
      { name = "finswitch-https", rule_type = "Basic", http_listener_name = "finswitch-https", backend_address_pool_name = "dc-backend", backend_http_settings_name = "dc-be-setting", rewrite_rule_set_name = "fswlive-cors", priority = 72 },
      { name = "fiplive-https", rule_type = "Basic", http_listener_name = "fiplive-https", backend_address_pool_name = "dc-backend", backend_http_settings_name = "dc-be-setting", rewrite_rule_set_name = "fiplive-secure-redirect", priority = 71 },
      { name = "fiulive-https", rule_type = "Basic", http_listener_name = "fiulive-https", backend_address_pool_name = "dc-backend", backend_http_settings_name = "dc-be-setting", rewrite_rule_set_name = "hsts-header-rule", priority = 70 },
      { name = "tenantadmin-fiulive", rule_type = "Basic", http_listener_name = "tenantadmin-fiulive", backend_address_pool_name = "dc-backend", backend_http_settings_name = "dc-be-setting", priority = 91 },
      { name = "tools-https", rule_type = "Basic", http_listener_name = "tools-https", backend_address_pool_name = "dc-backend", backend_http_settings_name = "dc-be-setting", priority = 74 },
      { name = "posthog-https", rule_type = "Basic", http_listener_name = "posthog-https", backend_address_pool_name = "posthog-backend", backend_http_settings_name = "dc-be-setting", priority = 69 }
      */
      { name = "finswitch-http", rule_type = "Basic", http_listener_name = "finswitch-http", backend_address_pool_name = "dc-backend", backend_http_settings_name = "dc-be-setting", priority = 86 },
    ]

    probes = [
      {
        name = "dc-hp", protocol = "Http", path = "/", host = "10.4.16.13", interval = 30, timeout = 30, unhealthy_threshold = 3, match = { body = null, status_code = ["200-600"] }
      }
    ]

    identity_key = "mi1"

    ssl_certificates = []

    rewrite_rule_sets = [
      {
        name = "hsts-header-rule"
        rewrite_rules = [
          { name = "hsts-header-rule", rule_sequence = 100, response_header_configurations = [{ header_name = "Strict-Transport-Security", header_value = "max-age=31536000; includeSubDomains" }] },
          { name = "x-xss protection", rule_sequence = 101, response_header_configurations = [{ header_name = "X-XSS-Protection", header_value = "1; mode=block" }] }
        ]
      },
      {
        name = "fiplive-secure-redirect"
        rewrite_rules = [
          { name = "dashboard", rule_sequence = 100, conditions = [{ variable = "http_req_Origin", pattern = "web.fiplive.finfactor.co.in", ignore_case = true, negate = false }], request_header_configurations = [{ header_name = "Origin", header_value = "" }] },
          { name = "canara-dash", rule_sequence = 101, conditions = [{ variable = "http_req_Origin", pattern = "web-canarabank.fiplive.finfactor.co.in", ignore_case = true, negate = false }], request_header_configurations = [{ header_name = "Origin", header_value = "" }] }
        ]
      },
      {
        name = "fswlive-cors"
        rewrite_rules = [
          { name = "NewRewrite", rule_sequence = 100, response_header_configurations = [{ header_name = "Access-Control-Allow-Origin", header_value = "https://fip.fswlive.finfactor.co.in" }] },
          { name = "NewRewrite", rule_sequence = 101, response_header_configurations = [{ header_name = "Access-Control-Allow-Methods", header_value = "GET, POST, PUT, DELETE, OPTIONS" }] },
          { name = "NewRewrite", rule_sequence = 102, response_header_configurations = [{ header_name = "Access-Control-Allow-Headers", header_value = "Content-Type, Authorization, X-Requested-With" }] },
          { name = "NewRewrite", rule_sequence = 103, response_header_configurations = [{ header_name = "Access-Control-Allow-Credentials", header_value = "true" }] },
          { name = "NewRewrite", rule_sequence = 104, response_header_configurations = [{ header_name = "Access-Control-Max-Age", header_value = "3600" }] },
          { name = "NewRewrite", rule_sequence = 105, conditions = [{ variable = "http_req_Access-Control-Request-Method", pattern = "OPTIONS", ignore_case = true, negate = false }], response_header_configurations = [{ header_name = "Access-Control-Allow-Origin", header_value = "https://fip.fswlive.finfactor.co.in" }] }
        ]
      }
    ]
  }
}
