mysql_servers = {
  "server1" = {
    name                         = "mysql-ci-fin-dev-01"
    resource_group_name          = "rg-ci-test-01"
    location                     = "centralindia"
    sku_name                     = "B_Standard_B1ms"
    mysql_version                = "8.0.21"
    administrator_login          = "ffdevadmin"
    administrator_password       = "P@ssw0rd1234!"
    backup_retention_days        = 3
    geo_redundant_backup_enabled = false
    public_network_access        = "Disabled"
    replication_role             = "None"

    storage = {
      auto_grow_enabled   = true
      io_scaling_enabled  = true
      iops                = 732
      size_gb             = 144
      log_on_disk_enabled = false
    }

    vnet_key                             = "vnet1"
    vnet_name                            = "vnet-ci-test-01"
    vnet_resource_group_name             = "rg-ci-test-01"
    private_dns_zone_name                = "fin-dev.private.mysql.database.azure.com"
    private_dns_zone_resource_group_name = "rg-ci-test-01"
    zone                                 = "1"

    tags = {
      product = "Common"
    }

    private_endpoint = {
      enabled              = true
      subnet_name          = "finfactor-dev-dmz-snet-02" # Using jump subnet for private endpoint
      private_dns_zone_ids = []
    }


  }
  /*
  "server2" = {
    name                         = "mysql-ci-finfactor-dev-01"
    resource_group_name          = "rg-ci-test-01"
    location                     = "centralindia"
    sku_name                     = "B_Standard_B2s"
    mysql_version                = "8.0.21"
    administrator_login          = "ffdevadmin"
    administrator_password       = "P@ssw0rd1234!"
    backup_retention_days        = 3
    geo_redundant_backup_enabled = false
    public_network_access        = "Disabled"
    replication_role             = "None"

    storage = {
      auto_grow_enabled   = true
      io_scaling_enabled  = true
      iops                = 732
      size_gb             = 144
      log_on_disk_enabled = false
    }

    delegated_subnet_name                = "finfactor-dev-mysql-snet"
    vnet_key                             = "vnet1"
    vnet_name                            = "vnet-ci-test-01"
    vnet_resource_group_name             = "rg-ci-test-01"
    private_dns_zone_name                = "finfactor-dev.private.mysql.database.azure.com"
    private_dns_zone_resource_group_name = "rg-ci-test-01"
    zone                                 = "2"

    tags = {
      product = "Common"
    }

  }*/
}
