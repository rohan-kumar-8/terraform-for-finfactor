storage_accounts = {
  "sa1" = {
    name                     = "staccfinfactordr01" #Name must be globally unique
    resource_group_name      = "rg-si-prod-hub-dr-01"
    location                 = "southindia"
    account_tier             = "Standard"
    account_replication_type = "LRS"

  }
}
