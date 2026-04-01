
mysql_servers = {
  "server1" = {
    name                         = "mysql-ci-fin-prod-01"
    resource_group_name          = "rg-ci-prod-hub-dc-01"
    location                     = "centralindia"
    sku_name                     = "GP_Standard_D2ds_v4"
    mysql_version                = "8.0.21"
    administrator_login          = "ffprodadmin"
    administrator_password       = "P@ssw0rd1234!"
    backup_retention_days        = 3
    geo_redundant_backup_enabled = false
    public_network_access        = "Disabled"

    storage = {
      auto_grow_enabled   = true
      io_scaling_enabled  = true
      iops                = 732
      size_gb             = 144
      log_on_disk_enabled = false
    }

    delegated_subnet_name                = "snet-ci-mysql-flex-01"
    vnet_key                             = "vnet1"
    vnet_name                            = "vnet-ci-finfactor-prod-01"
    vnet_resource_group_name             = "rg-ci-prod-hub-dc-01"
    private_dns_zone_name                = "fin-prod.private.mysql.database.azure.com"
    private_dns_zone_resource_group_name = "rg-ci-prod-hub-dc-01"
    zone                                 = "2"

    tags = {
      product = "Common"
    }

  }


}
