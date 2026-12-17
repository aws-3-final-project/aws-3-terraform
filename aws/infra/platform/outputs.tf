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
