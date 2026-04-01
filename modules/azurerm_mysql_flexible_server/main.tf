resource "azurerm_mysql_flexible_server" "this" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location

  # Admin credentials only for non-replica servers
  administrator_login    = var.create_mode == "Replica" ? null : var.administrator_login
  administrator_password = var.create_mode == "Replica" ? null : var.administrator_password

  sku_name = var.sku_name
  version  = var.mysql_version

  # Replica configuration
  create_mode      = var.create_mode
  source_server_id = var.create_mode == "Replica" ? var.source_server_id : null

  delegated_subnet_id = var.delegated_subnet_id != null ? var.delegated_subnet_id : (var.delegated_subnet_name != null ? data.azurerm_subnet.this[0].id : null)
  private_dns_zone_id = (var.delegated_subnet_id != null || var.delegated_subnet_name != null) && var.private_dns_zone_name != null ? azurerm_private_dns_zone.this[0].id : null

  zone = var.zone

  storage {
    auto_grow_enabled   = var.storage.auto_grow_enabled
    io_scaling_enabled  = var.storage.io_scaling_enabled
    iops                = var.storage.io_scaling_enabled ? null : var.storage.iops
    size_gb             = var.storage.size_gb
    log_on_disk_enabled = var.storage.log_on_disk_enabled
  }

  geo_redundant_backup_enabled = var.geo_redundant_backup_enabled
  public_network_access        = var.public_network_access
  backup_retention_days        = var.backup_retention_days
  tags                         = var.tags

  lifecycle {
    ignore_changes = [create_mode]
  }

  depends_on = [azurerm_private_dns_zone_virtual_network_link.this]
}

resource "azurerm_private_endpoint" "this" {
  count               = var.private_endpoint == null ? 0 : (var.private_endpoint.enabled ? 1 : 0)
  name                = var.private_endpoint.name != null ? var.private_endpoint.name : "${var.name}-pe"
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.private_endpoint.subnet_id

  private_service_connection {
    name                           = var.private_endpoint.private_service_connection_name != null ? var.private_endpoint.private_service_connection_name : "${var.name}-psc"
    private_connection_resource_id = azurerm_mysql_flexible_server.this.id
    is_manual_connection           = false
    subresource_names              = ["mysqlServer"]
  }

  private_dns_zone_group {
    name                 = "default"
    private_dns_zone_ids = var.private_endpoint.private_dns_zone_ids
  }
}

data "azurerm_subnet" "this" {
  count                = var.delegated_subnet_name != null ? 1 : 0
  name                 = var.delegated_subnet_name
  virtual_network_name = var.vnet_name
  resource_group_name  = coalesce(var.vnet_resource_group_name, var.resource_group_name)
}

resource "azurerm_private_dns_zone" "this" {
  count               = var.private_dns_zone_name != null ? 1 : 0
  name                = var.private_dns_zone_name
  resource_group_name = coalesce(var.private_dns_zone_resource_group_name, var.resource_group_name)
}

resource "azurerm_private_dns_zone_virtual_network_link" "this" {
  count                 = var.private_dns_zone_name != null && var.vnet_name != null ? 1 : 0
  name                  = "${var.vnet_name}-link"
  private_dns_zone_name = azurerm_private_dns_zone.this[0].name
  virtual_network_id    = data.azurerm_virtual_network.this[0].id
  resource_group_name   = coalesce(var.private_dns_zone_resource_group_name, var.resource_group_name)
}

data "azurerm_virtual_network" "this" {
  count               = var.vnet_name != null ? 1 : 0
  name                = var.vnet_name
  resource_group_name = coalesce(var.vnet_resource_group_name, var.resource_group_name)
}
