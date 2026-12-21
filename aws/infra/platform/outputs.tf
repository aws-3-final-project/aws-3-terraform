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

output "eks_cluster_name" {
  description = "EKS 클러스터 이름"
  value       = module.eks.cluster_name
}

# EKS 프라이빗 API 엔드포인트 제공
output "eks_cluster_endpoint" {
  description = "EKS 프라이빗 API 엔드포인트"
  value       = module.eks.cluster_endpoint
}

# EKS API 연결용 CA 데이터 제공
output "eks_cluster_certificate_authority_data" {
  description = "EKS API 연결용 CA 데이터"
  value       = module.eks.cluster_certificate_authority_data
}

# EKS API 보안 그룹 ID 제공
output "eks_api_security_group_id" {
  description = "EKS API 보안 그룹 ID"
  value       = module.eks.api_security_group_id
}

# EKS 노드 보안 그룹 ID 제공
output "eks_node_security_group_id" {
  description = "EKS 노드 보안 그룹 ID"
  value       = module.eks.node_security_group_id
}

# EKS 노드 IAM 역할 ARN 제공
output "eks_node_role_arn" {
  description = "EKS 노드 IAM 역할 ARN"
  value       = module.iam.eks_node_role_arn
}

# 앱 Secret 이름 (값은 CLI 로 넣는다: aws-3-deploy README)
output "was_keys_secret_name" {
  description = "WAS 암호화 키 Secret 이름"
  value       = module.secrets.was_keys_secret_name
}

output "redis_auth_secret_name" {
  description = "Redis 비밀번호 Secret 이름"
  value       = module.secrets.redis_auth_secret_name
}
