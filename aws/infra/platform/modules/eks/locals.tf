locals {
  cluster_name = "${var.namespace}-eks"

  api_security_group_name  = "${var.namespace}-sg-eks-api"
  node_security_group_name = "${var.namespace}-sg-eks-node"

  cluster_admin_policy_arn = "arn:${data.aws_partition.current.partition}:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
  auto_node_policy_arn     = "arn:${data.aws_partition.current.partition}:eks::aws:cluster-access-policy/AmazonEKSAutoNodePolicy"
}
