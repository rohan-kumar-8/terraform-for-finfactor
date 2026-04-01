storage_accounts = {
  "sa1" = {
    name                     = "finfactordevstacc" #Name must be globally unique
    resource_group_name      = "rg-ci-test-01"
    location                 = "centralindia"
    account_tier             = "Standard"
    account_replication_type = "LRS"

  }
  "func" = {
    name                     = "finfactorfuncappsa01" #Name must be globally unique
    resource_group_name      = "rg-ci-loansdevbackendcreatecon-01"
    location                 = "centralindia"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
  "func2" = {
    name                     = "finfactorfuncappsa02" #Name must be globally unique
    resource_group_name      = "rg-ci-finfactor-ui-01"
    location                 = "centralindia"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
}
