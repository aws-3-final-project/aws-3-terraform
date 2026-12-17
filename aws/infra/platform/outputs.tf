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

# EKS 클러스터 이름 제공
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
