output "api_security_group_id" {
  description = "EKS 프라이빗 API 보안 그룹 ID"
  value       = aws_security_group.eks_api.id
}

output "node_security_group_id" {
  description = "Custom NodeClass에서 사용할 EKS 노드 보안 그룹 ID"
  value       = aws_security_group.eks_node.id
}

output "cluster_security_group_id" {
  description = "AWS가 자동 생성하는 EKS 클러스터 보안 그룹 ID"
  value       = aws_eks_cluster.this.vpc_config[0].cluster_security_group_id
}
