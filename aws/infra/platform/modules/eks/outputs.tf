# 프라이빗 API 보안 그룹 ID 제공
output "api_security_group_id" {
  description = "EKS 프라이빗 API 보안 그룹 ID"
  value       = aws_security_group.eks_api.id
}

# 노드 배치에 사용할 보안 그룹 ID 제공
output "node_security_group_id" {
  description = "Custom NodeClass에서 사용할 EKS 노드 보안 그룹 ID"
  value       = aws_security_group.eks_node.id
}

# AWS가 생성한 클러스터 보안 그룹 ID 제공
output "cluster_security_group_id" {
  description = "AWS가 자동 생성하는 EKS 클러스터 보안 그룹 ID"
  value       = aws_eks_cluster.this.vpc_config[0].cluster_security_group_id
}

# 클러스터 이름 제공
output "cluster_name" {
  description = "EKS 클러스터 이름"
  value       = aws_eks_cluster.this.name
}

# 클러스터 ARN 제공
output "cluster_arn" {
  description = "EKS 클러스터 ARN"
  value       = aws_eks_cluster.this.arn
}

# 프라이빗 API 엔드포인트 제공
output "cluster_endpoint" {
  description = "EKS 프라이빗 API 엔드포인트"
  value       = aws_eks_cluster.this.endpoint
}

# Kubernetes 연결용 CA 데이터 제공
output "cluster_certificate_authority_data" {
  description = "EKS Kubernetes 연결용 CA 데이터"
  value       = aws_eks_cluster.this.certificate_authority[0].data
}

# 클러스터 Kubernetes 버전 제공
output "cluster_version" {
  description = "EKS 클러스터 Kubernetes 버전"
  value       = aws_eks_cluster.this.version
}
