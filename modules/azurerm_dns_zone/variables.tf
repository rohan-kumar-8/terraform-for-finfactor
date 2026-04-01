variable "name" {
  description = "The name of the DNS Zone."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the Resource Group."
  type        = string
}

variable "tags" {
  description = "A mapping of tags to assign to the resource."
  type        = map(string)
  default     = {}
}

variable "a_records" {
  description = "List of A records."
  type = list(object({
    name    = string
    ttl     = number
    records = list(string)
  }))
  default = []
}

variable "cname_records" {
  description = "List of CNAME records."
  type = list(object({
    name   = string
    ttl    = number
    record = string
  }))
  default = []
}

variable "mx_records" {
  description = "List of MX records."
  type = list(object({
    name = string
    ttl  = number
    records = list(object({
      preference = number
      exchange   = string
    }))
  }))
  default = []
}

variable "txt_records" {
  description = "List of TXT records."
  type = list(object({
    name = string
    ttl  = number
    records = list(object({
      value = string
    }))
  }))
  default = []
}
