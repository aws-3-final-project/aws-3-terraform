# EKS Cluster의 AWS 리소스 관리용 IAM Role ARN
output "eks_cluster_role_arn" {
  description = "EKS Cluster IAM Role ARN"
  value       = aws_iam_role.eks_cluster.arn

  depends_on = [
    aws_iam_role_policy_attachment.eks_cluster,
  ]
}

# EKS Auto Mode Node의 IAM Role ARN
output "eks_node_role_arn" {
  description = "EKS Auto Mode Node IAM Role ARN"
  value       = aws_iam_role.eks_node.arn

  depends_on = [
    aws_iam_role_policy_attachment.eks_node,
  ]
}

# RDS Proxy의 Secrets Manager 접근용 IAM Role ARN
output "rds_proxy_role_arn" {
  description = "IAM role ARN for RDS Proxy"
  value       = aws_iam_role.rds_proxy.arn

  depends_on = [
    aws_iam_role_policy_attachment.rds_proxy,
  ]
}

# RDS Enhanced Monitoring의 OS 지표 수집용 IAM Role ARN
output "rds_monitoring_role_arn" {
  description = "IAM role ARN for RDS Enhanced Monitoring"
  value       = aws_iam_role.rds_monitoring.arn

  depends_on = [
    aws_iam_role_policy_attachment.rds_monitoring,
  ]
}

# WAS Pod의 RDS Proxy IAM 인증 접속용 Role ARN
output "was_role_arn" {
  description = "IAM role ARN for WAS Pod Identity"
  value       = aws_iam_role.was.arn

  depends_on = [
    aws_iam_role_policy_attachment.was,
  ]
}

# AWS Backup의 리소스 백업 수행용 IAM Role ARN
output "backup_role_arn" {
  description = "IAM role ARN for AWS Backup"
  value       = aws_iam_role.backup.arn

  depends_on = [
    aws_iam_role_policy_attachment.backup,
  ]
}

# AWS Backup의 백업 데이터 복원용 IAM Role ARN
output "restore_role_arn" {
  description = "IAM role ARN for AWS Backup Restore"
  value       = aws_iam_role.restore.arn

  depends_on = [
    aws_iam_role_policy_attachment.restore,
  ]
}

# Grafana Pod의 CloudWatch 조회용 Role ARN
output "grafana_role_arn" {
  description = "IAM role ARN for Grafana Pod Identity"
  value       = aws_iam_role.grafana.arn

  depends_on = [
    aws_iam_role_policy_attachment.grafana,
  ]
}

# External Secrets Operator Pod의 Secrets Manager 읽기용 Role ARN
output "external_secrets_role_arn" {
  description = "IAM role ARN for External Secrets Operator Pod Identity"
  value       = aws_iam_role.external_secrets.arn

  depends_on = [
    aws_iam_role_policy_attachment.external_secrets,
  ]
}

# Loki Pod의 로그 버킷 접근용 Role ARN
output "loki_role_arn" {
  description = "IAM role ARN for Loki Pod Identity"
  value       = aws_iam_role.loki.arn

  depends_on = [
    aws_iam_role_policy_attachment.loki,
  ]
}
