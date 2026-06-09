# 01-aks-foundation/main.tf

locals {
  resource_name_prefix = "${var.project}-${var.environment}"
  
  default_tags = merge({
    project     = var.project
    environment = var.environment
    owner       = "jagmohan-kumar"
    hands_on    = "01-aks-foundation"
    managed_by  = "terraform"
  }, var.tags)
}

# AWS equivalent: VPC
resource "azurerm_resource_group" "this" {
  name     = "${local.resource_name_prefix}-rg-${var.location}"
  location = var.location
  tags     = local.default_tags
}

# AWS equivalent: VPC with subnets
module "vnet" {
  source              = "../modules/vnet"
  resource_group_name = azurerm_resource_group.this.name
  location            = azurerm_resource_group.this.location
  vnet_name           = "${local.resource_name_prefix}-vnet-${var.location}"
  address_space       = ["10.0.0.0/16"]
  
  subnets = {
    "aks-subnet" = {
      address_prefix = "10.0.1.0/24"
      associate_nsg  = true
    }
    "private-endpoint-subnet" = {
      address_prefix = "10.0.2.0/24"
      associate_nsg  = false
    }
  }

  nsg_rules = [
    {
      name                       = "AllowHTTPSInbound"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "443"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
  ]

  tags = local.default_tags
}

# AWS equivalent: CloudWatch Log Group
module "log_analytics" {
  source              = "../modules/log-analytics"
  resource_group_name = azurerm_resource_group.this.name
  location            = azurerm_resource_group.this.location
  workspace_name      = "${local.resource_name_prefix}-law-${var.location}"
  retention_days      = 30
  tags                = local.default_tags
}

# AWS equivalent: ECR
module "acr" {
  source              = "../modules/acr"
  resource_group_name = azurerm_resource_group.this.name
  location            = azurerm_resource_group.this.location
  registry_name       = replace("${local.resource_name_prefix}acr${var.location}", "-", "") # ACR name must be alphanumeric
  sku                 = "Standard"
  tags                = local.default_tags
}

resource "azurerm_role_assignment" "aks_pull" {
  principal_id                     = module.aks.kubelet_identity.object_id
  role_definition_name             = "AcrPull"
  scope                            = module.acr.registry_id
  skip_service_principal_aad_check = true
}

# AWS equivalent: EKS
module "aks" {
  source                     = "../modules/aks"
  resource_group_name        = azurerm_resource_group.this.name
  location                   = azurerm_resource_group.this.location
  cluster_name               = "${local.resource_name_prefix}-aks-${var.location}"
  kubernetes_version         = var.kubernetes_version
  vnet_subnet_id             = module.vnet.subnet_ids["aks-subnet"]
  log_analytics_workspace_id = module.log_analytics.workspace_id
  node_count                 = 1
  vm_size                    = "Standard_D2s_v3"
  service_cidr               = "10.2.0.0/16"
  dns_service_ip             = "10.2.0.10"
  tags                       = local.default_tags
}
