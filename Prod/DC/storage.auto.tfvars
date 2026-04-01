storage_accounts = {
  "sa1" = {
    name                     = "staccfinfactorprod" #Name must be globally unique
    resource_group_name      = "rg-ci-prod-hub-dc-01"
    location                 = "centralindia"
    account_tier             = "Standard"
    account_replication_type = "LRS"

  }
}
