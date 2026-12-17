locals {
  # 클러스터
  cluster_name = "${var.namespace}-eks"

  # 보안 그룹
  api_security_group_name  = "${var.namespace}-sg-eks-api"
  node_security_group_name = "${var.namespace}-sg-eks-node"

  # 접근 정책
  cluster_admin_policy_arn = "arn:${data.aws_partition.current.partition}:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
  auto_node_policy_arn     = "arn:${data.aws_partition.current.partition}:eks::aws:cluster-access-policy/AmazonEKSAutoNodePolicy"

  # 컨트롤 플레인 로그
  cluster_log_group_name = "/aws/eks/${local.cluster_name}/cluster"
  cluster_log_types = [
    "api",
    "audit",
    "authenticator",
    "controllerManager",
    "scheduler",
  ]
}
