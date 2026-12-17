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

# Management EC2의 SSM 통신 및 AWS 리소스 접근용 IAM Role ARN
output "management_role_arn" {
  description = "Management EC2 IAM Role ARN"
  value       = aws_iam_role.management.arn
}

# Management EC2에 IAM Role을 연결하기 위한 Instance Profile 이름
output "management_instance_profile_name" {
  description = "Management EC2 IAM 인스턴스 프로파일 이름"
  value       = aws_iam_instance_profile.management.name

  depends_on = [
    aws_iam_role_policy_attachment.management,
  ]
}

# EKS 관리자 접근용 IAM 역할 ARN 제공
output "platform_admin_role_arn" {
  description = "Platform Admin IAM Role ARN"
  value       = aws_iam_role.platform_admin.arn
}

# EKS 관리자 접근용 IAM 사용자 ARN 제공
output "platform_admin_user_arn" {
  description = "Platform Admin IAM User ARN"
  value       = aws_iam_user.cluster_admin.arn
}
