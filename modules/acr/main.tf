# modules/acr/main.tf

resource "azurerm_container_registry" "this" {
  name                = var.registry_name
  resource_group_name = var.resource_group_name
  location            = var.location
  sku                 = var.sku
  admin_enabled       = false # Best practice: disable admin user, use Managed Identity/SP
  tags                = var.tags
}
