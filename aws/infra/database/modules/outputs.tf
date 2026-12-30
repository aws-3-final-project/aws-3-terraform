# RDS
output "rds_identifier" {
  description = "RDS 인스턴스 식별자"
  value       = aws_db_instance.this.identifier
}

output "rds_arn" {
  description = "RDS 인스턴스 ARN"
  value       = aws_db_instance.this.arn
}

output "rds_address" {
  description = "RDS 인스턴스 접속 주소"
  value       = aws_db_instance.this.address
}

output "rds_port" {
  description = "RDS 포트"
  value       = aws_db_instance.this.port
}

output "db_name" {
  description = "데이터베이스 이름"
  value       = aws_db_instance.this.db_name
}

# Secrets Manager
output "master_secret_arn" {
  description = "RDS가 관리하는 관리자 계정 Secret ARN"
  value       = aws_db_instance.this.master_user_secret[0].secret_arn
}

# Security Group
output "rds_security_group_id" {
  description = "RDS Security Group ID"
  value       = aws_security_group.rds.id
}

# Subnet Group
output "db_subnet_group_name" {
  description = "RDS DB Subnet Group 이름"
  value       = aws_db_subnet_group.this.name
}
