# terraform {
#   required_providers {
#     azurerm = {
#       source  = "hashicorp/azurerm"
#       version = "4.56.0"
#     }
#   }
#   # backend "azurerm" {
#   #   resource_group_name  = "saurabh_rg"
#   #   storage_account_name = "saurabh10031stg"
#   #   container_name       = "tfstate"
#   #   key                  = "dev/terraform.tfstate"
#   # }
# }

# provider "azurerm" {
#   features {}
#   subscription_id = "98473d5b-c639-404e-9bf2-91559fe65ff8"
# }