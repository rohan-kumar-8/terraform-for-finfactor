#create an storage account in the subscription before running other terraform scripts to store tfstate file

terraform {
  backend "azurerm" {
    subscription_id      = "3d10cd3f-a65e-4778-9e9b-d1fc0350051d"
    resource_group_name  = "rg-ci-terraform-tfstate-dc-01"
    storage_account_name = "stcitfstateproddc01"
    container_name       = "prod-dr-tfstate"
    key                  = "dr.terraform.tfstate"
  }
}
