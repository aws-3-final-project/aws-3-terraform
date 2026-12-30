# RDS
output "rds_address" {
  description = "RDS 직접 접속 주소"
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
  description = "RDS가 관리하고 Proxy가 사용하는 공용 계정 Secret ARN"
  value       = module.database.master_secret_arn
}

output "rds_proxy_resource_id" {
  description = "RDS Proxy Resource ID"
  value       = split(":", module.database.rds_proxy_arn)[6]
}

output "rds_db_username" {
  description = "WAS에서 사용할 DB 사용자 이름"
  value       = local.rds.username
}

# WAS 접속 정보 (aws-3-deploy 의 DB_HOST · DB_PORT, ExternalSecret 원격 키에 사용)
#   비밀번호 값은 넣지 않는다: WAS는 RDS가 관리하는 Secret 을 파일로 받아서 읽는다
output "was_db_connection" {
  description = "WAS의 RDS 직접 접속 정보 (secret_key 는 RDS 관리형 Secret ARN)"
  value = {
    host       = module.database.rds_address
    port       = module.database.rds_port
    username   = local.rds.username
    secret_key = module.database.master_secret_arn
  }
}
