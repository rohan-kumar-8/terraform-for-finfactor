variable "name" {
  description = "Name of the Azure Firewall."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group."
  type        = string
}

variable "location" {
  description = "Azure region location."
  type        = string
}

variable "sku_name" {
  description = "SKU name of the Azure Firewall. Possible values are AZFW_Hub, AZFW_VNet."
  type        = string
  default     = "AZFW_VNet"
}

variable "sku_tier" {
  description = "SKU tier of the Azure Firewall. Possible values are Standard, Premium."
  type        = string
  default     = "Standard"
}

variable "tags" {
  description = "A mapping of tags to assign to the resource."
  type        = map(string)
  default     = {}
}

variable "zones" {
  description = "Specifies the availability zones in which the Azure Firewall should be created."
  type        = list(string)
  default     = []
}

variable "firewall_policy_id" {
  description = "The ID of the Firewall Policy applied to this Firewall."
  type        = string
  default     = null
}

variable "dns_proxy_enabled" {
  description = "Whether DNS proxy is enabled."
  type        = bool
  default     = false
}

variable "dns_servers" {
  description = "A list of DNS servers that the Azure Firewall will direct DNS traffic to."
  type        = list(string)
  default     = []
}

variable "threat_intel_mode" {
  description = "The operation mode for Threat Intelligence. Possible values are Alert, Deny, Off."
  type        = string
  default     = "Alert"
}

variable "private_ip_ranges" {
  description = "A list of SNAT private CIDR IP ranges."
  type        = list(string)
  default     = []
}

# IP Configuration
variable "subnet_id" {
  description = "The ID of the AzureFirewallSubnet."
  type        = string
}

variable "public_ip_address_id" {
  description = "The ID of the Public IP Address. Required if 'create_public_ip' is false."
  type        = string
  default     = null
}

# Public IP Creation
variable "create_public_ip" {
  description = "Whether to create a new Public IP for the Firewall."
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

variable "public_ip_zones" {
  description = "Zones for the Public IP."
  type        = list(string)
  default     = null
}

variable "public_ip_key" {
  description = "Key of the Public IP to associate with the Firewall."
  type        = string
  default     = null
}
