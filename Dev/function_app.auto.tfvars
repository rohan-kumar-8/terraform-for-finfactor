function_apps = {
  "fa1" = {
    location                = "centralindia"
    resource_group_name     = "rg-ci-loansdevbackendcreatecon-01"
    storage_account_key     = "func" # References key in storage.auto.tfvars
    linux_function_name     = "loansdemobackend01"
    linux_service_plan_name = "asp-linux-func"
    tags = {
      product = "Common"
    }
  }
  "fa2" = {
    location                  = "centralindia"
    resource_group_name       = "rg-ci-finfactor-ui-01"
    storage_account_key       = "func2" # References key in storage.auto.tfvars
    windows_function_name     = "loansdevbackend01"
    windows_service_plan_name = "asp-windows-func"
    tags = {
      product = "Common"
    }
  }
}
