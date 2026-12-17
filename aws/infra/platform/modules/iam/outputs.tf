output "eks_cluster_role_arn" {
  description = "EKS Cluster IAM Role ARN"
  value       = aws_iam_role.eks_cluster.arn

  depends_on = [
    aws_iam_role_policy_attachment.eks_cluster,
  ]
}

output "eks_node_role_arn" {
  description = "EKS Auto Mode Node IAM Role ARN"
  value       = aws_iam_role.eks_node.arn

  depends_on = [
    aws_iam_role_policy_attachment.eks_node,
  ]
}

output "rds_proxy_role_arn" {
  description = "IAM role ARN for RDS Proxy"
  value       = aws_iam_role.rds_proxy.arn

  depends_on = [
    aws_iam_role_policy_attachment.rds_proxy,
  ]
}

output "rds_monitoring_role_arn" {
  description = "IAM role ARN for RDS Enhanced Monitoring"
  value       = aws_iam_role.rds_monitoring.arn

  depends_on = [
    aws_iam_role_policy_attachment.rds_monitoring,
  ]
}

output "was_role_arn" {
  description = "IAM role ARN for WAS Pod Identity"
  value       = aws_iam_role.was.arn

  depends_on = [
    aws_iam_role_policy_attachment.was,
  ]
}

output "backup_role_arn" {
  description = "IAM role ARN for AWS Backup"
  value       = aws_iam_role.backup.arn

  depends_on = [
    aws_iam_role_policy_attachment.backup,
  ]
}

output "restore_role_arn" {
  description = "IAM role ARN for AWS Backup Restore"
  value       = aws_iam_role.restore.arn

  depends_on = [
    aws_iam_role_policy_attachment.restore,
  ]
}
