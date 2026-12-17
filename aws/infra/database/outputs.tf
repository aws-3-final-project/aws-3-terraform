# RDS
output "rds_address" {
  description = "DB 초기화용 RDS 직접 접속 주소"
  value       = module.database.rds_address
}

output "rds_port" {
  description = "MySQL 접속 포트"
  value       = module.database.rds_port
}

output "db_name" {
  description = "데이터베이스 이름"
  value       = module.database.db_name
}

# RDS Proxy
output "rds_proxy_endpoint" {
  description = "애플리케이션용 RDS Proxy 접속 주소"
  value       = module.database.rds_proxy_endpoint
}

# Secrets Manager
output "master_secret_arn" {
  description = "RDS 관리자 계정 Secret ARN"
  value       = module.database.master_secret_arn
}

output "app_secret_arn" {
  description = "애플리케이션 DB 계정 Secret ARN"
  value       = module.database.app_secret_arn
}

output "rds_proxy_resource_id" {
  description = "RDS Proxy Resource ID"
  value       = split(":", module.database.rds_proxy_arn)[6]
}

output "rds_db_username" {
  description = "WAS에서 사용할 DB 사용자 이름"
  value       = local.rds.username
}