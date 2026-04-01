variable "name" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "size" {
  type = string
}

variable "admin_username" {
  type = string
}

variable "admin_password" {
  type      = string
  sensitive = true
  default   = null
}

variable "os_type" {
  type = string
}

variable "nic_name" {
  type = string
}

variable "vnet_name" {
  type = string
}

variable "subnet_name" {
  type = string
}

variable "vnet_resource_group_name" {
  type    = string
  default = null
}

variable "private_ip_address_allocation" {
  type    = string
  default = "Dynamic"
}

variable "os_disk" {
  type = object({
    caching              = string
    storage_account_type = string
    disk_size_gb         = optional(number)
  })
}

variable "source_image_reference" {
  type = object({
    publisher = string
    offer     = string
    sku       = string
    version   = string
  })
}

variable "disable_password_authentication" {
  type    = bool
  default = false
}

variable "ssh_public_key" {
  type    = string
  default = null
}

variable "tags" {
  type    = map(string)
  default = {}
}

variable "enable_public_ip" {
  description = "Enable public IP for the virtual machine"
  type        = bool
  default     = false
}

variable "public_ip_id" {
  description = "The ID of the Public IP to associate with the NIC"
  type        = string
  default     = null
}

variable "network_security_group" {
  description = "Network Security Group configuration"
  type = object({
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
  })
  default = null
}
