#create an storage account in the subscription before running other terraform scripts to store tfstate file

terraform {
  backend "azurerm" {
    resource_group_name  = "rg-ci-terraform-tfstate-01"
    storage_account_name = "stciterraformtfstate01"
    container_name       = "dev-tfstate"
    key                  = "dev.terraform.tfstate"
  }
}
