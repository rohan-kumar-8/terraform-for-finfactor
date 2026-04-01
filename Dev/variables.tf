variable "subscription_id" {
  type        = string
  description = "Azure Subscription ID"
}

variable "client_id" {
  type        = string
  description = "Service Principal Client ID"
}

variable "client_secret" {
  type        = string
  description = "Service Principal Client Secret"
  sensitive   = true
}

variable "tenant_id" {
  type        = string
  description = "Service Principal Tenant ID"
}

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


    replication_role = optional(string)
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

variable "resource_groups" {
  description = "Map of Resource Groups"
  type = map(object({
    name     = string
    location = string
    tags     = optional(map(string))
  }))
  default = {}
}

variable "virtual_networks" {
  description = "Map of Virtual Network configurations"
  type = map(object({
    location            = string
    resource_group_name = string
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
  default = {}
}

variable "public_ips" {
  description = "Map of Public IP configurations"
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    allocation_method   = optional(string)
    sku                 = optional(string)
    tags                = optional(map(string))
  }))
  default = {}
}

variable "nat_gateways" {
  description = "Map of NAT Gateway configurations"
  type = map(object({
    name                          = string
    resource_group_name           = string
    location                      = string
    public_ip_names               = list(string)
    subnet_names                  = list(string)
    vnet_key                      = optional(string)
    vnet_name                     = string
    public_ip_resource_group_name = optional(string)
    vnet_resource_group_name      = optional(string)
    tags                          = optional(map(string))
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
    name                     = string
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
    node_count                  = number
    service_cidr                = string
    dns_service_ip              = string
    pod_cidr                    = string
    zones                       = optional(list(string))
    tags                        = optional(map(string))
  }))
  default = {}
}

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

variable "function_apps" {
  description = "Map of Function App configurations"
  type = map(object({
    location                  = string
    resource_group_name       = string
    storage_account_key       = string
    linux_function_name       = optional(string)
    linux_service_plan_name   = optional(string)
    windows_function_name     = optional(string)
    windows_service_plan_name = optional(string)
    dotnet_version            = optional(string, "v6.0")
    tags                      = optional(map(string))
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

variable "maintenance_configurations" {
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    scope               = string
    window = optional(object({
      start_date_time      = string
      expiration_date_time = optional(string)
      duration             = string
      time_zone            = string
      recur_every          = string
    }))
    tags = optional(map(string))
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

variable "front_door_profiles" {
  type = map(object({
    name                = string
    resource_group_name = string
    sku_name            = optional(string)
    tags                = optional(map(string))
  }))
  default = {}
}
