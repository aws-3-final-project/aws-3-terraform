output "vnet_id" {
  description = "VNet ID"
  value       = azurerm_virtual_network.this.id
}

output "private_app_subnet_id" {
  description = "Private Application Subnet ID"
  value       = azurerm_subnet.private_app.id
}

output "private_db_subnet_id" {
  description = "Private Database Subnet ID"
  value       = azurerm_subnet.private_db.id
}

output "private_endpoint_subnet_id" {
  description = "Private Endpoint Subnet ID"
  value       = azurerm_subnet.private_endpoint.id
}

output "private_mgmt_subnet_id" {
  description = "Private Management Subnet ID"
  value       = azurerm_subnet.private_mgmt.id
}

output "bastion_subnet_id" {
  description = "Azure Bastion Subnet ID"
  value       = azurerm_subnet.bastion.id
}

output "lb_public_ip_id" {
  description = "로드 밸런서용 Public IP ID"
  value       = azurerm_public_ip.lb.id
}

output "lb_public_ip_address" {
  description = "로드 밸런서용 Public IP 주소 (DNS 레코드가 가리킬 주소)"
  value       = azurerm_public_ip.lb.ip_address
}

output "nat_public_ip_address" {
  description = "아웃바운드 Public IP 주소 (AKS API 허용 IP 에 등록)"
  value       = azurerm_public_ip.nat.ip_address
}

output "mysql_private_dns_zone_id" {
  description = "MySQL Private DNS Zone ID"
  value       = azurerm_private_dns_zone.this["mysql"].id
}

output "acr_private_dns_zone_id" {
  description = "ACR Private DNS Zone ID"
  value       = azurerm_private_dns_zone.this["acr"].id
}

output "blob_private_dns_zone_id" {
  description = "Blob Private DNS Zone ID"
  value       = azurerm_private_dns_zone.this["blob"].id
}

output "key_vault_private_dns_zone_id" {
  description = "Key Vault Private DNS Zone ID"
  value       = azurerm_private_dns_zone.this["key-vault"].id
}
