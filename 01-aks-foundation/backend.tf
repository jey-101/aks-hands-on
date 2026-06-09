# 01-aks-foundation/backend.tf

terraform {
  backend "azurerm" {
    # Use partial configuration. Values will be supplied via -backend-config or .tfbackend file
    # storage_account_name = "tfstate<random_suffix>"
    # container_name       = "tfstate"
    # key                  = "01-aks-foundation/terraform.tfstate"
  }
}
