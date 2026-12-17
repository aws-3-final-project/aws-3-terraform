output "rds_proxy_role_arn" {
  description = "IAM role ARN for RDS Proxy"
  value       = module.iam.rds_proxy_role_arn
}

output "rds_monitoring_role_arn" {
  description = "IAM role ARN for RDS Enhanced Monitoring"
  value       = module.iam.rds_monitoring_role_arn
}

output "backup_role_arn" {
  description = "IAM role ARN for AWS Backup"
  value       = module.iam.backup_role_arn
}

output "restore_role_arn" {
  description = "IAM role ARN for AWS Backup Restore"
  value       = module.iam.restore_role_arn
}

output "management_instance_id" {
  description = "Management EC2 인스턴스 ID"
  value       = module.management.instance_id
}

output "management_private_ip" {
  description = "Management EC2의 프라이빗 IPv4 주소"
  value       = module.management.private_ip
}

output "management_security_group_id" {
  description = "RDS 접근 규칙의 소스로 사용할 Management EC2 보안 그룹 ID"
  value       = module.management.security_group_id
}

output "management_role_arn" {
  description = "Management EC2 IAM Role ARN"
  value       = module.iam.management_role_arn
}
