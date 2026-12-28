# platform, database 가 terraform_remote_state 로 읽는 값
#   이름을 바꾸거나 지우면 읽는 쪽의 plan 이 실패함

output "vnet_id" {
  description = "VNet ID"
  value       = module.network.vnet_id
}

output "private_app_subnet_id" {
  description = "Private Application Subnet ID"
  value       = module.network.private_app_subnet_id
}

output "private_db_subnet_id" {
  description = "Private Database Subnet ID"
  value       = module.network.private_db_subnet_id
}

output "private_endpoint_subnet_id" {
  description = "Private Endpoint Subnet ID"
  value       = module.network.private_endpoint_subnet_id
}

output "private_mgmt_subnet_id" {
  description = "Private Management Subnet ID"
  value       = module.network.private_mgmt_subnet_id
}

output "bastion_subnet_id" {
  description = "Azure Bastion Subnet ID"
  value       = module.network.bastion_subnet_id
}

output "lb_public_ip_id" {
  description = "로드 밸런서용 Public IP ID"
  value       = module.network.lb_public_ip_id
}

output "lb_public_ip_address" {
  description = "로드 밸런서용 Public IP 주소 (DNS 레코드가 가리킬 주소)"
  value       = module.network.lb_public_ip_address
}

output "nat_public_ip_address" {
  description = "아웃바운드 Public IP 주소 (AKS API 허용 IP 에 등록)"
  value       = module.network.nat_public_ip_address
}

output "mysql_private_dns_zone_id" {
  description = "MySQL Private DNS Zone ID"
  value       = module.network.mysql_private_dns_zone_id
}

output "acr_private_dns_zone_id" {
  description = "ACR Private DNS Zone ID"
  value       = module.network.acr_private_dns_zone_id
}

output "blob_private_dns_zone_id" {
  description = "Blob Private DNS Zone ID"
  value       = module.network.blob_private_dns_zone_id
}

output "key_vault_private_dns_zone_id" {
  description = "Key Vault Private DNS Zone ID"
  value       = module.network.key_vault_private_dns_zone_id
}
