output "backup_role_arn" {
  description = "IAM role ARN for AWS Backup"
  value       = module.iam.backup_role_arn
}

output "restore_role_arn" {
  description = "IAM role ARN for AWS Backup Restore"
  value       = module.iam.restore_role_arn
}

output "dr_bucket_name" {
  description = "DR 데이터 저장 버킷 이름"
  value       = module.s3.dr_bucket_name
}

output "dr_bucket_arn" {
  description = "DR 데이터 저장 버킷 ARN"
  value       = module.s3.dr_bucket_arn
}

# 첫 객체를 업로드할 때 해당 경로가 S3 콘솔에 표시된다.
output "dr_prefixes" {
  description = "DR 파일 전송에 사용할 S3 객체 키 접두사"
  value = {
    rds_failover  = "rds/failover/"
    rds_failback  = "rds/failback/"
    loki_failover = "loki/failover/"
    loki_failback = "loki/failback/"
    cloudwatch    = "cloudwatch/logs/"
  }
}
