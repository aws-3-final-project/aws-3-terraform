# AWS Backup의 리소스 백업 수행용 IAM Role ARN
output "backup_role_arn" {
  description = "IAM role ARN for AWS Backup"
  value       = aws_iam_role.backup.arn

  depends_on = [
    aws_iam_role_policy_attachment.backup,
    aws_iam_role_policy_attachment.s3_backup,
  ]
}

# AWS Backup의 백업 데이터 복원용 IAM Role ARN
output "restore_role_arn" {
  description = "IAM role ARN for AWS Backup Restore"
  value       = aws_iam_role.restore.arn

  depends_on = [
    aws_iam_role_policy_attachment.restore,
    aws_iam_role_policy_attachment.s3_restore,
  ]
}
