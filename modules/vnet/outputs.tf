# modules/vnet/outputs.tf

output "vnet_id" {
  value       = azurerm_virtual_network.this.id
  description = "The ID of the VNet"
}

output "subnet_ids" {
  value       = { for k, v in azurerm_subnet.this : k => v.id }
  description = "Map of subnet names to IDs"
}

output "nsg_id" {
  value       = azurerm_network_security_group.this.id
  description = "The ID of the NSG"
}
