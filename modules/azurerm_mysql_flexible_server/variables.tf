variable "name" {
  description = "Name of the MySQL Flexible Server"
  type        = string
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "sku_name" {
  description = "SKU Name (e.g., GP_Standard_D2ds_v4)"
  type        = string
  default     = "GP_Standard_D2ds_v4"
}

variable "mysql_version" {
  description = "MySQL Version"
  type        = string
  default     = "8.0.21"
}

variable "administrator_login" {
  type = string
}

variable "administrator_password" {
  type      = string
  sensitive = true
}

variable "backup_retention_days" {
  type    = number
  default = 7
}

variable "delegated_subnet_name" {
  description = "Subnet name for VNet integration"
  type        = string
  default     = null
}

variable "vnet_name" {
  description = "VNet name for VNet integration"
  type        = string
  default     = null
}

variable "vnet_resource_group_name" {
  type    = string
  default = null
}

variable "private_dns_zone_name" {
  description = "Private DNS Zone Name"
  type        = string
  default     = null
}

variable "private_dns_zone_resource_group_name" {
  type    = string
  default = null
}

variable "zone" {
  type    = string
  default = "1"
}

variable "tags" {
  type    = map(string)
  default = {}
}

variable "geo_redundant_backup_enabled" {
  type    = bool
  default = false
}

variable "public_network_access" {
  type    = string
  default = "Disabled"
}

variable "storage" {
  type = object({
    auto_grow_enabled   = optional(bool, true)
    io_scaling_enabled  = optional(bool, false)
    iops                = optional(number)
    size_gb             = optional(number)
    log_on_disk_enabled = optional(bool, false)
  })
  default = {}
}





variable "replication_role" {
  type    = string
  default = null
}

variable "source_server_id" {
  type    = string
  default = null
}

variable "create_mode" {
  description = "The creation mode. Can be 'Default', 'Replica', 'PointInTimeRestore', or 'GeoRestore'"
  type        = string
  default     = "Default"
}

variable "delegated_subnet_id" {
  description = "Subnet ID for VNet integration (overrides delegated_subnet_name)"
  type        = string
  default     = null
}

variable "private_endpoint" {
  description = "Configuration for Private Endpoint"
  type = object({
    enabled                         = bool
    subnet_id                       = string
    private_dns_zone_ids            = list(string)
    name                            = optional(string)
    private_service_connection_name = optional(string)
  })
  default = null
}
