variable "name" {
  description = "Name of the Application Gateway"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group"
  type        = string
}

variable "location" {
  description = "Azure region location"
  type        = string
}

variable "virtual_network_name" {
  description = "Name of the Virtual Network where the Subnet should be created."
  type        = string
  default     = null
}

variable "virtual_network_resource_group_name" {
  description = "Resource Group of the Virtual Network."
  type        = string
  default     = null
}

variable "subnet_name" {
  description = "Name of the Subnet to create."
  type        = string
  default     = null
}

variable "subnet_address_prefixes" {
  description = "Address prefixes for the Subnet."
  type        = list(string)
  default     = []
}

variable "create_subnet" {
  description = "Boolean flag to indicate if a new Subnet should be created."
  type        = bool
  default     = false
}

variable "public_ip_name" {
  description = "Name of the Public IP to create."
  type        = string
  default     = null
}

variable "public_ip_sku" {
  description = "SKU of the Public IP."
  type        = string
  default     = "Standard"
}

variable "public_ip_allocation_method" {
  description = "Allocation method of the Public IP."
  type        = string
  default     = "Static"
}

variable "create_public_ip" {
  description = "Boolean flag to indicate if a new Public IP should be created."
  type        = bool
  default     = false
}

variable "public_ip_zones" {
  description = "A collection of availability zones to spread the Public IP over."
  type        = list(string)
  default     = null
}

variable "tags" {
  description = "A mapping of tags to assign to the resource."
  type        = map(string)
  default     = {}
}

variable "zones" {
  description = "A collection of availability zones to spread the Application Gateway over."
  type        = list(string)
  default     = []
}

variable "enable_http2" {
  description = "Is HTTP2 enabled on the Application Gateway?"
  type        = bool
  default     = false
}

variable "fips_enabled" {
  description = "Is FIPS enabled on the Application Gateway?"
  type        = bool
  default     = false
}

variable "firewall_policy_id" {
  description = "The ID of the Web Application Firewall Policy."
  type        = string
  default     = null
}

variable "force_firewall_policy_association" {
  description = "Is the Firewall Policy associated with the Application Gateway forced?"
  type        = bool
  default     = false
}

variable "sku" {
  description = "The SKU of the Application Gateway."
  type = object({
    name     = string
    tier     = string
    capacity = optional(number)
  })
}

variable "autoscale_configuration" {
  description = "Autoscale configuration."
  type = object({
    min_capacity = number
    max_capacity = optional(number)
  })
  default = null
}

variable "gateway_ip_configuration" {
  description = "The Gateway IP Configuration."
  type = object({
    name      = string
    subnet_id = optional(string)
  })
}

variable "frontend_ip_configurations" {
  description = "List of Frontend IP Configurations."
  type = list(object({
    name                            = string
    subnet_id                       = optional(string)
    private_ip_address              = optional(string)
    public_ip_address_id            = optional(string)
    private_ip_address_allocation   = optional(string)
    private_link_configuration_name = optional(string)
  }))
}

variable "frontend_ports" {
  description = "List of Frontend Ports."
  type = list(object({
    name = string
    port = number
  }))
}

variable "backend_address_pools" {
  description = "List of Backend Address Pools."
  type = list(object({
    name         = string
    fqdns        = optional(list(string), [])
    ip_addresses = optional(list(string), [])
  }))
}

variable "backend_http_settings" {
  description = "List of Backend HTTP Settings."
  type = list(object({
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
}

variable "http_listeners" {
  description = "List of HTTP Listeners."
  type = list(object({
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
}

variable "request_routing_rules" {
  description = "List of Request Routing Rules."
  type = list(object({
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
}

variable "probes" {
  description = "List of Probes."
  type = list(object({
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
  }))
  default = []
}

variable "identity" {
  description = "The Managed Identity configuration."
  type = object({
    type         = string
    identity_ids = list(string)
  })
  default = null
}

variable "ssl_certificates" {
  description = "List of SSL Certificates."
  type = list(object({
    name                = string
    data                = optional(string)
    password            = optional(string)
    key_vault_secret_id = optional(string)
  }))
  default = []
}

variable "redirect_configurations" {
  description = "List of Redirect Configurations."
  type = list(object({
    name                 = string
    redirect_type        = string
    target_listener_name = optional(string)
    target_url           = optional(string)
    include_path         = optional(bool)
    include_query_string = optional(bool)
  }))
  default = []
}

variable "rewrite_rule_sets" {
  description = "List of Rewrite Rule Sets."
  type = list(object({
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
  }))
  default = []
}
