# platform, database 가 terraform_remote_state 로 읽는 값
#   이름을 바꾸거나 지우면 읽는 쪽의 plan 이 실패함

output "vpc_id" {
  description = "VPC ID"
  value       = module.network.vpc_id
}

output "private_app_subnet_ids" {
  description = "Private Application Subnet ID 목록"
  value       = module.network.private_app_subnet_ids
}

output "private_app_subnet_ids_by_az" {
  description = "가용 영역을 키로 하는 Private Application Subnet ID 맵"
  value       = module.network.private_app_subnet_ids_by_az
}

output "private_app_subnet_cidrs" {
  description = "Private Application Subnet CIDR 목록 (database 보안 그룹의 허용 대상)"
  value       = module.network.private_app_subnet_cidrs
}

output "private_db_subnet_ids" {
  description = "Private Database Subnet ID 목록"
  value       = module.network.private_db_subnet_ids
}

output "endpoint_security_group_id" {
  description = "Interface VPC Endpoint용 보안 그룹 ID"
  value       = module.network.endpoint_security_group_id
}
