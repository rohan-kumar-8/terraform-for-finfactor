variable "name" {
    type = string
}
variable "resource_group_name" {
    type = string
}
variable "location" {
    type = string
}
variable "account_tier" {
    default = "Standard"
}
variable "account_replication_type" {
    default = "LRS"
}
variable "tags" {
    type = map(string)
    default = {}
}
