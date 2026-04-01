mysql_servers = {
  "server1" = {
    name                = "mysql-si-fin-prod-dr-01"
    resource_group_name = "rg-si-prod-hub-dr-01"
    location            = "southindia"
    sku_name            = "GP_Standard_D2ds_v4"
    mysql_version       = "8.0.21"

    # For replica, admin credentials are inherited from source
    administrator_login    = null
    administrator_password = null

    backup_retention_days        = 3
    geo_redundant_backup_enabled = false
    public_network_access        = "Disabled"

    # Replica configuration
    create_mode      = "Replica"
    source_server_id = "/subscriptions/3d10cd3f-a65e-4778-9e9b-d1fc0350051d/resourceGroups/rg-ci-prod-hub-dc-01/providers/Microsoft.DBforMySQL/flexibleServers/mysql-ci-fin-prod-01"

    storage = {
      auto_grow_enabled   = true
      io_scaling_enabled  = true
      iops                = 732
      size_gb             = 144
      log_on_disk_enabled = false
    }

    # Use delegated subnet for VNet integration (same as primary)
    delegated_subnet_name                = "snet-si-mysql-flex-01"
    vnet_key                             = "vnet1"
    vnet_name                            = "vnet-si-finfactor-dr-01"
    vnet_resource_group_name             = "rg-si-prod-hub-dr-01"
    private_dns_zone_name                = "fin-prod.private.mysql.database.azure.com"
    private_dns_zone_resource_group_name = "rg-si-prod-hub-dr-01"
    zone                                 = null

    tags = {
      product = "Common"
    }
  }
}

