variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "aks_name" {
  type = string
}

variable "dns_prefix" {
  type = string
}

variable "kubernetes_version" {
  type = string
}

variable "vnet_name" {
  type = string
}

variable "aks_subnet_name" {
  type = string
}

variable "user_assigned_identity_name" {
  description = "AKS control-plane identity"
  type        = string
}


variable "default_node_pool_name" {
  description = "Name of the default node pool"
  type        = string
  default     = "system"
}

variable "temporary_name_for_rotation" {
  description = "Specifies the name of the temporary node pool used to cycle the default node pool for VM resizing"
  type        = string
  default     = null
}

variable "node_vm_size" {
  type = string
}

variable "node_count" {
  type = number
}

variable "node_os_disk_size_gb" {
  type    = number
  default = 128
}

variable "service_cidr" {
  type = string
}

variable "dns_service_ip" {
  type = string
}

variable "pod_cidr" {
  type = string
}


variable "default_node_pool_max_pods" {
  type    = number
  default = 30
}

variable "enable_auto_scaling" {
  type    = bool
  default = false
}

variable "min_count" {
  type    = number
  default = null
}

variable "max_count" {
  type    = number
  default = null
}

variable "zones" {
  type    = list(string)
  default = null
}

variable "additional_node_pools" {
  description = "List of additional node pools"
  type = list(object({
    name                = string
    vm_size             = string
    node_count          = optional(number)
    enable_auto_scaling = optional(bool, false)
    min_count           = optional(number)
    max_count           = optional(number)
    os_disk_size_gb     = optional(number, 128)
    max_pods            = optional(number, 30)
    zones               = optional(list(string), null)
    mode                = optional(string, "User")
    os_type             = optional(string, "Linux")
    taints              = optional(list(string))
    labels              = optional(map(string))
  }))
  default = []
}

variable "tags" {
  type    = map(string)
  default = {}
}
