# 01-aks-foundation/outputs.tf

output "resource_group_name" {
  value = azurerm_resource_group.this.name
}

output "vnet_id" {
  value = module.vnet.vnet_id
}

output "subnet_ids" {
  value = module.vnet.subnet_ids
}

output "cluster_name" {
  value = module.aks.cluster_name
}

output "cluster_endpoint" {
  value = module.aks.cluster_fqdn
}

output "kubelet_identity_object_id" {
  value = module.aks.kubelet_identity.object_id
}

output "acr_login_server" {
  value = module.acr.login_server
}

output "oidc_issuer_url" {
  value = module.aks.oidc_issuer_url
}
