terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
  client_id       = var.client_id
  client_secret   = var.client_secret
  tenant_id       = var.tenant_id
}

module "resource_group" {
  source   = "../modules/azurerm_resource_group"
  for_each = var.resource_groups

  name     = each.value.name
  location = each.value.location
  tags     = each.value.tags
}


module "networking" {
  source   = "../modules/azurerm_virtual_network"
  for_each = var.virtual_networks

  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  vnet_name           = each.value.vnet_name
  vnet_address_space  = each.value.vnet_address_space
  subnets             = each.value.subnets
  tags                = each.value.tags != null ? each.value.tags : var.tags

  depends_on = [module.resource_group]
}

module "public_ip" {
  source   = "../modules/azurerm_public_ip"
  for_each = var.public_ips

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  allocation_method   = each.value.allocation_method
  sku                 = each.value.sku
  tags                = each.value.tags

  depends_on = [module.resource_group]
}

module "nat_gateway" {
  source   = "../modules/azurerm_nat_gateway"
  for_each = var.nat_gateways

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location

  public_ip_names = each.value.public_ip_names
  subnet_names    = each.value.subnet_names
  vnet_name       = each.value.vnet_name
  tags            = each.value.tags

  public_ip_ids = [for name in each.value.public_ip_names : one([for k, pip in module.public_ip : pip.id if pip.name == name])]
  subnet_ids    = [for sname in each.value.subnet_names : lookup(module.networking[each.value.vnet_key].subnet_ids, sname)]

  depends_on = [module.public_ip, module.networking]
}

module "storage_account" {
  source   = "../modules/azurerm_storage_account"
  for_each = var.storage_accounts

  name                     = each.value.name
  resource_group_name      = each.value.resource_group_name
  location                 = each.value.location
  account_tier             = each.value.account_tier
  account_replication_type = each.value.account_replication_type
  tags                     = each.value.tags

  depends_on = [module.resource_group]
}

module "virtual_machine" {
  source   = "../modules/azurerm_virtual_machine"
  for_each = var.virtual_machines

  name                          = each.value.name
  resource_group_name           = each.value.resource_group_name
  location                      = each.value.location
  os_type                       = each.value.os_type
  size                          = each.value.size
  admin_username                = each.value.admin_username
  admin_password                = each.value.admin_password
  ssh_public_key                = each.value.ssh_public_key
  vnet_name                     = each.value.vnet_name
  subnet_name                   = each.value.subnet_name
  vnet_resource_group_name      = each.value.vnet_resource_group_name
  nic_name                      = each.value.nic_name
  private_ip_address_allocation = each.value.private_ip_address_allocation
  os_disk                       = each.value.os_disk
  source_image_reference        = each.value.source_image_reference
  tags                          = each.value.tags

  disable_password_authentication = each.value.disable_password_authentication

  enable_public_ip = each.value.enable_public_ip
  public_ip_id     = each.value.enable_public_ip == true && each.value.public_ip_name != null ? module.public_ip[each.value.public_ip_name].id : null

  network_security_group = each.value.network_security_group

  depends_on = [module.networking, module.resource_group, module.public_ip]
}


module "mysql_flexible_server" {
  source   = "../modules/azurerm_mysql_flexible_server"
  for_each = var.mysql_servers

  name                                 = each.value.name
  resource_group_name                  = each.value.resource_group_name
  location                             = each.value.location
  sku_name                             = each.value.sku_name
  mysql_version                        = each.value.mysql_version
  administrator_login                  = each.value.administrator_login
  administrator_password               = each.value.administrator_password
  backup_retention_days                = each.value.backup_retention_days
  delegated_subnet_name                = each.value.delegated_subnet_name
  vnet_name                            = each.value.vnet_name
  vnet_resource_group_name             = each.value.vnet_resource_group_name
  private_dns_zone_name                = each.value.private_dns_zone_name
  private_dns_zone_resource_group_name = each.value.private_dns_zone_resource_group_name
  zone                                 = each.value.zone
  tags                                 = each.value.tags

  delegated_subnet_id = each.value.delegated_subnet_name != null ? lookup(module.networking[each.value.vnet_key].subnet_ids, each.value.delegated_subnet_name, null) : null

  geo_redundant_backup_enabled = each.value.geo_redundant_backup_enabled
  public_network_access        = each.value.public_network_access
  replication_role             = each.value.replication_role
  source_server_id             = each.value.source_server_id

  storage = each.value.storage

  private_endpoint = each.value.private_endpoint != null ? {
    enabled                         = each.value.private_endpoint.enabled
    subnet_id                       = lookup(module.networking[each.value.vnet_key].subnet_ids, each.value.private_endpoint.subnet_name, null)
    private_dns_zone_ids            = each.value.private_endpoint.private_dns_zone_ids # For now simplify, maybe revisit if we need to pass the zone created by this module itself (cyclic dependency risk if inside same module?)
    name                            = each.value.private_endpoint.name
    private_service_connection_name = each.value.private_endpoint.private_service_connection_name
  } : null


  depends_on = [module.networking, module.resource_group]
}

module "vpn_gateway" {
  source   = "../modules/azurerm_virtual_network_gateway"
  for_each = var.vpn_gateways

  gateway_name             = each.value.name
  resource_group_name      = each.value.resource_group_name
  location                 = each.value.location
  vnet_name                = each.value.vnet_name
  gateway_subnet_prefix    = each.value.gateway_subnet_prefix
  public_ip_names          = each.value.public_ip_names
  sku                      = each.value.sku
  generation               = each.value.generation
  vpn_client_address_space = each.value.vpn_client_address_space
  aad_audience             = each.value.aad_audience
  aad_issuer               = coalesce(each.value.aad_issuer, "https://sts.windows.net/${var.tenant_id}/")
  aad_tenant               = coalesce(each.value.aad_tenant, "https://login.microsoftonline.com/${var.tenant_id}/")
  tags                     = each.value.tags

  local_network_gateways = each.value.local_network_gateways
  connections            = each.value.connections

  depends_on = [module.networking, module.resource_group]
}

module "aks" {
  source   = "../modules/azurerm_kubernetes_cluster"
  for_each = var.aks_clusters

  aks_name                    = each.value.name
  location                    = each.value.location
  resource_group_name         = each.value.resource_group_name
  dns_prefix                  = each.value.dns_prefix
  kubernetes_version          = each.value.kubernetes_version
  vnet_name                   = each.value.vnet_name
  aks_subnet_name             = each.value.aks_subnet_name
  user_assigned_identity_name = each.value.user_assigned_identity_name
  node_vm_size                = each.value.node_vm_size
  node_count                  = each.value.node_count
  service_cidr                = each.value.service_cidr
  dns_service_ip              = each.value.dns_service_ip
  pod_cidr                    = each.value.pod_cidr
  zones                       = each.value.zones != null ? each.value.zones : ["1", "2", "3"]
  tags                        = each.value.tags

  depends_on = [module.networking, module.resource_group]
}


module "automation_account" {
  source   = "../modules/azurerm_automation_account"
  for_each = var.automation_accounts

  automation_account_name       = each.value.name
  location                      = each.value.location
  resource_group_name           = each.value.resource_group_name
  sku_name                      = each.value.sku_name
  public_network_access_enabled = each.value.public_network_access_enabled
  identity_type                 = each.value.identity_type
  tags                          = each.value.tags

  depends_on = [module.resource_group]
}

module "function_app" {
  source   = "../modules/azurerm_function_app"
  for_each = var.function_apps

  location                   = each.value.location
  resource_group_name        = each.value.resource_group_name
  storage_account_name       = module.storage_account[each.value.storage_account_key].name
  storage_account_access_key = module.storage_account[each.value.storage_account_key].primary_access_key
  linux_function_name        = each.value.linux_function_name
  linux_service_plan_name    = each.value.linux_service_plan_name
  windows_function_name      = each.value.windows_function_name
  windows_service_plan_name  = each.value.windows_service_plan_name
  dotnet_version             = each.value.dotnet_version
  tags                       = each.value.tags

  depends_on = [module.resource_group, module.storage_account]
}

module "container_registry" {
  source   = "../modules/azurerm_container_registry"
  for_each = var.container_registries

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  sku                 = each.value.sku
  admin_enabled       = each.value.admin_enabled
  tags                = each.value.tags

  depends_on = [module.resource_group]
}

module "data_factory" {
  source   = "../modules/azurerm_data_factory"
  for_each = var.data_factories

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  tags                = each.value.tags

  depends_on = [module.resource_group]
}

module "key_vault" {
  source   = "../modules/azurerm_key_vault"
  for_each = var.key_vaults

  name                       = each.value.name
  resource_group_name        = each.value.resource_group_name
  location                   = each.value.location
  tenant_id                  = var.tenant_id
  rbac_authorization_enabled = each.value.rbac_authorization_enabled
  sku_name                   = each.value.sku_name
  tags                       = each.value.tags

  depends_on = [module.resource_group]
}

module "route_table" {
  source   = "../modules/azurerm_route_table"
  for_each = var.route_tables

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  routes              = each.value.routes
  tags                = each.value.tags

  depends_on = [module.resource_group]
}

module "maintenance_configuration" {
  source   = "../modules/azurerm_maintenance_configuration"
  for_each = var.maintenance_configurations

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  scope               = each.value.scope
  tags                = each.value.tags

  depends_on = [module.resource_group]
}

module "managed_identity" {
  source   = "../modules/azurerm_user_assigned_identity"
  for_each = var.managed_identities

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  tags                = each.value.tags

  depends_on = [module.resource_group]
}

module "front_door" {
  source   = "../modules/azurerm_cdn_frontdoor"
  for_each = var.front_door_profiles

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  sku_name            = each.value.sku_name
  tags                = each.value.tags

  depends_on = [module.resource_group]
}

