# ==============================================================================
# Production DC Main Configuration
# Defines all resources for the Data Center (DC) environment.
# ==============================================================================

# ==============================================================================
# Provider & Data Sources
# ==============================================================================
provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
  client_id       = var.client_id
  client_secret   = var.client_secret
  tenant_id       = var.tenant_id
}

# ==============================================================================
# Resource Groups
# ==============================================================================
module "resource_group" {
  source   = "../../modules/azurerm_resource_group"
  for_each = var.resource_groups

  name     = each.value.name
  location = each.value.location
  tags     = try(each.value.tags, {})
}

# ==============================================================================
# Networking
# ==============================================================================
module "vnet" {
  source   = "../../modules/azurerm_virtual_network"
  for_each = var.virtual_networks

  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  vnet_name           = each.value.vnet_name
  vnet_address_space  = each.value.vnet_address_space
  subnets             = each.value.subnets
  tags                = try(each.value.tags, {})

  depends_on = [module.resource_group]
}

module "public_ip" {
  source   = "../../modules/azurerm_public_ip"
  for_each = var.public_ips

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  allocation_method   = each.value.allocation_method
  sku                 = each.value.sku
  domain_name_label   = lookup(each.value, "domain_name_label", null)
  tags                = each.value.tags

  depends_on = [module.resource_group]
}

module "nat_gateway" {
  source   = "../../modules/azurerm_nat_gateway_prod"
  for_each = var.nat_gateways

  nat_gateway_name      = each.value.nat_gateway_name
  resource_group_name   = each.value.resource_group_name
  location              = each.value.location
  public_ip_prefix_name = each.value.public_ip_prefix_name

  subnet_ids = {
    for subnet_name, vnet_key in each.value.subnet_associations :
    subnet_name => module.vnet[vnet_key].subnet_ids[subnet_name]
  }

  depends_on = [module.vnet, module.resource_group]
}

# ==============================================================================
# Storage
# ==============================================================================
module "storage_account" {
  source   = "../../modules/azurerm_storage_account"
  for_each = var.storage_accounts

  name                     = each.value.name
  resource_group_name      = each.value.resource_group_name
  location                 = each.value.location
  account_tier             = each.value.account_tier
  account_replication_type = each.value.account_replication_type
  tags                     = each.value.tags

  depends_on = [module.resource_group]
}

# ==============================================================================
# Compute
# ==============================================================================
module "virtual_machine" {
  source   = "../../modules/azurerm_virtual_machine"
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

  depends_on = [module.vnet, module.resource_group, module.public_ip]
}

module "vpn_gateway" {
  source   = "../../modules/azurerm_virtual_network_gateway"
  for_each = var.vpn_gateways

  gateway_name             = each.value.gateway_name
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

  depends_on = [module.vnet, module.resource_group]
}

# ==============================================================================
# Security & Identity
# ==============================================================================
module "managed_identity" {
  source   = "../../modules/azurerm_user_assigned_identity"
  for_each = var.managed_identities

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  tags                = each.value.tags

  depends_on = [module.resource_group]
}

# ==============================================================================
# Firewall & Security Policies
# ==============================================================================
module "firewall_policy" {
  source   = "../../modules/azurerm_firewall_policy"
  for_each = var.firewall_policies

  name                              = each.value.name
  resource_group_name               = each.value.resource_group_name
  location                          = each.value.location
  tags                              = each.value.tags
  sku                               = each.value.sku
  auto_learn_private_ranges_enabled = each.value.auto_learn_private_ranges_enabled
  base_policy_id                    = each.value.base_policy_id
  private_ip_ranges                 = each.value.private_ip_ranges
  threat_intelligence_mode          = each.value.threat_intelligence_mode
  intrusion_detection               = each.value.intrusion_detection
  dns                               = each.value.dns
  rule_collection_groups            = each.value.rule_collection_groups

  depends_on = [module.resource_group]
}

module "firewall" {
  source   = "../../modules/azurerm_firewall"
  for_each = var.firewalls

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  tags                = each.value.tags
  sku_name            = each.value.sku_name
  sku_tier            = each.value.sku_tier
  zones               = each.value.zones

  firewall_policy_id = each.value.firewall_policy_key != null ? module.firewall_policy[each.value.firewall_policy_key].id : null

  dns_proxy_enabled = each.value.dns_proxy_enabled
  dns_servers       = each.value.dns_servers
  threat_intel_mode = each.value.threat_intel_mode
  private_ip_ranges = each.value.private_ip_ranges

  # Network
  subnet_id = module.vnet[each.value.virtual_network_key].subnet_ids[each.value.subnet_name]

  # Public IP
  create_public_ip            = each.value.create_public_ip
  public_ip_name              = each.value.public_ip_name
  public_ip_sku               = each.value.public_ip_sku
  public_ip_allocation_method = each.value.public_ip_allocation_method
  public_ip_zones             = each.value.public_ip_zones

  public_ip_address_id = each.value.public_ip_key != null ? module.public_ip[each.value.public_ip_key].id : null

  depends_on = [module.resource_group, module.vnet, module.firewall_policy, module.public_ip]
}

# ==============================================================================
# Containers (AKS)
# ==============================================================================
module "aks" {
  source   = "../../modules/azurerm_kubernetes_cluster"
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
  node_count                  = each.value.enable_auto_scaling ? null : each.value.node_count
  min_count                   = each.value.min_count
  max_count                   = each.value.max_count
  enable_auto_scaling         = each.value.enable_auto_scaling
  default_node_pool_max_pods  = each.value.default_node_pool_max_pods
  service_cidr                = each.value.service_cidr
  dns_service_ip              = each.value.dns_service_ip
  pod_cidr                    = each.value.pod_cidr
  zones                       = each.value.zones != null ? each.value.zones : ["1", "2", "3"]

  default_node_pool_name = each.value.default_node_pool_name
  additional_node_pools  = each.value.additional_node_pools

  tags = each.value.tags

  depends_on = [module.vnet, module.resource_group]
}

# ==============================================================================
# Management & Governance
# ==============================================================================
module "automation_account" {
  source   = "../../modules/azurerm_automation_account"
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

module "container_registry" {
  source   = "../../modules/azurerm_container_registry"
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
  source   = "../../modules/azurerm_data_factory"
  for_each = var.data_factories

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  tags                = each.value.tags

  depends_on = [module.resource_group]
}

module "key_vault" {
  source   = "../../modules/azurerm_key_vault"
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
  source   = "../../modules/azurerm_route_table"
  for_each = var.route_tables

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  routes              = each.value.routes
  tags                = each.value.tags

  depends_on = [module.resource_group]
}

module "front_door" {
  source   = "../../modules/azurerm_cdn_frontdoor"
  for_each = var.front_door_profiles

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  sku_name            = each.value.sku_name
  tags                = each.value.tags

  depends_on = [module.resource_group]
}

# ==============================================================================
# Databases
# ==============================================================================
module "mysql_flexible_server" {
  source   = "../../modules/azurerm_mysql_flexible_server"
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

  delegated_subnet_id = each.value.delegated_subnet_name != null ? lookup(module.vnet[each.value.vnet_key].subnet_ids, each.value.delegated_subnet_name, null) : null

  geo_redundant_backup_enabled = each.value.geo_redundant_backup_enabled
  public_network_access        = each.value.public_network_access

  # Replica configuration
  create_mode      = lookup(each.value, "create_mode", "Default")
  source_server_id = lookup(each.value, "source_server_id", null)

  storage = each.value.storage

  private_endpoint = each.value.private_endpoint != null ? {
    enabled                         = each.value.private_endpoint.enabled
    subnet_id                       = lookup(module.vnet[each.value.vnet_key].subnet_ids, each.value.private_endpoint.subnet_name, null)
    private_dns_zone_ids            = each.value.private_endpoint.private_dns_zone_ids # For now simplify, maybe revisit if we need to pass the zone created by this module itself (cyclic dependency risk if inside same module?)
    name                            = each.value.private_endpoint.name
    private_service_connection_name = each.value.private_endpoint.private_service_connection_name
  } : null


  depends_on = [module.vnet, module.resource_group]
}

module "waf_policy" {
  source   = "../../modules/azurerm_web_application_firewall_policy"
  for_each = var.waf_policies

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  tags                = each.value.tags

  custom_rules    = each.value.custom_rules
  managed_rules   = each.value.managed_rules
  policy_settings = each.value.policy_settings

  depends_on = [module.resource_group]
}

module "application_gateway" {
  source   = "../../modules/azurerm_application_gateway"
  for_each = var.application_gateways

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  tags                = each.value.tags
  zones               = each.value.zones

  enable_http2                      = each.value.enable_http2
  fips_enabled                      = each.value.fips_enabled
  firewall_policy_id                = each.value.waf_policy_key != null ? module.waf_policy[each.value.waf_policy_key].id : each.value.firewall_policy_id
  force_firewall_policy_association = each.value.force_firewall_policy_association

  # Subnet creation
  create_subnet                       = each.value.create_subnet
  subnet_name                         = each.value.subnet_name
  virtual_network_name                = each.value.virtual_network_name
  virtual_network_resource_group_name = each.value.virtual_network_resource_group_name
  subnet_address_prefixes             = each.value.subnet_address_prefixes

  # Public IP creation
  create_public_ip            = each.value.create_public_ip
  public_ip_name              = each.value.public_ip_name
  public_ip_sku               = each.value.public_ip_sku
  public_ip_allocation_method = each.value.public_ip_allocation_method
  public_ip_zones             = each.value.public_ip_zones

  sku                     = each.value.sku
  autoscale_configuration = each.value.autoscale_configuration
  gateway_ip_configuration = merge(each.value.gateway_ip_configuration, {
    subnet_id = each.value.gateway_ip_configuration.subnet_id != null ? each.value.gateway_ip_configuration.subnet_id : (each.value.vnet_key != null && each.value.subnet_name != null ? lookup(module.vnet[each.value.vnet_key].subnet_ids, each.value.subnet_name, null) : null)
  })

  frontend_ip_configurations = [
    for ip in each.value.frontend_ip_configurations : merge(ip, {
      subnet_id = ip.subnet_id != null ? ip.subnet_id : (ip.private_ip_address != null && each.value.vnet_key != null && each.value.subnet_name != null ? lookup(module.vnet[each.value.vnet_key].subnet_ids, each.value.subnet_name, null) : null)
    })
  ]
  frontend_ports        = each.value.frontend_ports
  backend_address_pools = each.value.backend_address_pools
  backend_http_settings = each.value.backend_http_settings
  http_listeners        = each.value.http_listeners
  request_routing_rules = each.value.request_routing_rules
  probes                = each.value.probes
  identity = each.value.identity_key != null ? {
    type         = "UserAssigned"
    identity_ids = [module.managed_identity[each.value.identity_key].id]
  } : each.value.identity
  ssl_certificates        = each.value.ssl_certificates
  redirect_configurations = each.value.redirect_configurations
  rewrite_rule_sets       = each.value.rewrite_rule_sets

  depends_on = [module.resource_group, module.vnet, module.waf_policy, module.managed_identity]
}


module "dns_zone" {
  source   = "../../modules/azurerm_dns_zone"
  for_each = var.dns_zones

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  tags                = each.value.tags
  a_records           = each.value.a_records
  cname_records       = each.value.cname_records
  mx_records          = each.value.mx_records
  txt_records         = each.value.txt_records

  depends_on = [module.resource_group]
}

module "traffic_manager" {
  source   = "../../modules/azurerm_traffic_manager"
  for_each = var.traffic_managers

  name                   = each.value.name
  resource_group_name    = each.value.resource_group_name
  traffic_routing_method = each.value.traffic_routing_method
  tags                   = each.value.tags
  dns_config             = each.value.dns_config
  monitor_config         = each.value.monitor_config
  endpoints              = each.value.endpoints

  depends_on = [module.resource_group, module.public_ip]
}

module "virtual_network_peering" {
  source   = "../../modules/azurerm_virtual_network_peering"
  for_each = var.virtual_network_peerings

  name                         = each.value.name
  resource_group_name          = each.value.resource_group_name
  virtual_network_name         = each.value.virtual_network_name
  remote_virtual_network_id    = each.value.remote_virtual_network_id
  allow_virtual_network_access = each.value.allow_virtual_network_access
  allow_forwarded_traffic      = each.value.allow_forwarded_traffic
  allow_gateway_transit        = each.value.allow_gateway_transit
  use_remote_gateways          = each.value.use_remote_gateways

  depends_on = [module.vnet]
}

module "monitor_metric_alert" {
  source   = "../../modules/monitor_metric_alert"
  for_each = var.monitor_metric_alerts

  name                                                         = each.value.name
  resource_group_name                                          = each.value.resource_group_name
  target_resource_key                                          = each.value.target_resource_key
  scopes                                                       = length(each.value.scopes) > 0 ? each.value.scopes : (each.value.target_resource_type == "Microsoft.OperationalInsights/workspaces" ? [module.log_analytics_workspace["law-common"].id] : [try(module.mysql_flexible_server[coalesce(each.value.target_resource_key, each.key)].id, module.aks[coalesce(each.value.target_resource_key, each.key)].aks_id, "")])
  description                                                  = each.value.description
  enabled                                                      = each.value.enabled
  auto_mitigate                                                = each.value.auto_mitigate
  frequency                                                    = each.value.frequency
  window_size                                                  = each.value.window_size
  severity                                                     = each.value.severity
  target_resource_location                                     = each.value.target_resource_location
  target_resource_type                                         = each.value.target_resource_type
  tags                                                         = each.value.tags
  criteria                                                     = each.value.criteria
  application_insights_web_test_location_availability_criteria = each.value.application_insights_web_test_location_availability_criteria
  actions                                                      = each.value.actions

  action_group_ids_map = { for k, v in module.action_group : k => v.id }

  depends_on = [module.resource_group, module.action_group, module.log_analytics_workspace, module.mysql_flexible_server]
}

/*

module "monitor_activity_log_alert" {
  source   = "../../modules/monitor_activity_log_alert"
  for_each = var.monitor_activity_log_alerts

  monitor_activity_log_alerts = { "${each.key}" = each.value }
  action_group_ids_map        = { for k, v in module.action_group : k => v.id }

  depends_on = [module.resource_group, module.action_group]
}
*/
module "action_group" {
  source   = "../../modules/monitor_action_group"
  for_each = var.action_groups

  name                         = each.value.name
  resource_group_name          = each.value.resource_group_name
  short_name                   = each.value.short_name
  enabled                      = each.value.enabled
  location                     = each.value.location
  tags                         = each.value.tags
  email_receivers              = each.value.email_receivers
  sms_receivers                = each.value.sms_receivers
  voice_receivers              = each.value.voice_receivers
  webhook_receivers            = each.value.webhook_receivers
  arm_role_receivers           = each.value.arm_role_receivers
  azure_app_push_receivers     = each.value.azure_app_push_receivers
  automation_runbook_receivers = each.value.automation_runbook_receivers

  depends_on = [module.resource_group]
}

module "monitor_smart_detector_alert_rule" {
  source   = "../../modules/monitor_smart_detector_alert_rule"
  for_each = var.monitor_smart_detector_alerts

  monitor_smart_detector_alerts = { "${each.key}" = merge(each.value, { scope_resource_ids = length(each.value.scope_resource_ids) > 0 ? each.value.scope_resource_ids : [module.application_insights[each.value.target_resource_key].id] }) }
  action_group_ids_map          = { for k, v in module.action_group : k => v.id }

  depends_on = [module.resource_group, module.action_group, module.application_insights]
}

module "monitor_resource_health_alert" {
  source   = "../../modules/monitor_activity_log_alert"
  for_each = var.monitor_resource_health_alerts

  monitor_activity_log_alerts = { "${each.key}" = each.value }
  action_group_ids_map        = { for k, v in module.action_group : k => v.id }

  depends_on = [module.resource_group, module.action_group]
}


module "monitor_service_health_alert" {
  source   = "../../modules/monitor_activity_log_alert"
  for_each = var.monitor_service_health_alerts

  monitor_activity_log_alerts = { "${each.key}" = each.value }
  action_group_ids_map        = { for k, v in module.action_group : k => v.id }

  depends_on = [module.resource_group, module.action_group]
}


module "monitor_log_alert" {
  source   = "../../modules/monitor_scheduled_query_rules_alert"
  for_each = var.monitor_log_alerts

  monitor_log_alerts   = { "${each.key}" = merge(each.value, { scopes = length(each.value.scopes) > 0 ? each.value.scopes : [module.log_analytics_workspace["law-common"].id] }) }
  action_group_ids_map = { for k, v in module.action_group : k => v.id }

  depends_on = [module.resource_group, module.action_group, module.log_analytics_workspace]
}


# ==============================================================================
# Monitoring & Alerts
# ==============================================================================
module "log_analytics_workspace" {
  source   = "../../modules/azurerm_log_analytics_workspace"
  for_each = var.log_analytics_workspaces

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  sku                 = each.value.sku
  retention_in_days   = each.value.retention_in_days
  tags                = each.value.tags

  depends_on = [module.resource_group]
}

module "monitor_workspace" {
  source   = "../../modules/azurerm_monitor_workspace"
  for_each = var.monitor_workspaces

  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  tags                = each.value.tags

  depends_on = [module.resource_group]
}

module "application_insights" {
  source   = "../../modules/azurerm_application_insights"
  for_each = var.application_insights

  name                                  = each.value.name
  location                              = each.value.location
  resource_group_name                   = each.value.resource_group_name
  application_type                      = each.value.application_type
  daily_data_cap_in_gb                  = each.value.daily_data_cap_in_gb
  daily_data_cap_notifications_disabled = each.value.daily_data_cap_notifications_disabled
  retention_in_days                     = each.value.retention_in_days
  sampling_percentage                   = each.value.sampling_percentage
  disable_ip_masking                    = each.value.disable_ip_masking
  workspace_id                          = module.log_analytics_workspace[each.value.workspace_key].id
  local_authentication_disabled         = each.value.local_authentication_disabled
  internet_ingestion_enabled            = each.value.internet_ingestion_enabled
  internet_query_enabled                = each.value.internet_query_enabled
  force_customer_storage_for_profiler   = each.value.force_customer_storage_for_profiler
  tags                                  = each.value.tags

  depends_on = [module.resource_group, module.log_analytics_workspace]
}
