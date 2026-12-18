locals {
  # EKS
  eks_cluster_role_name = "${var.namespace}-iamrole-eks-cluster"
  eks_node_role_name    = "${var.namespace}-iamrole-eks-node"

  # Database
  rds_proxy_role_name      = "${var.namespace}-iamrole-rds-proxy"
  rds_monitoring_role_name = "${var.namespace}-iamrole-rds-monitoring"

  # Backup & Restore
  backup_role_name  = "${var.namespace}-iamrole-backup"
  restore_role_name = "${var.namespace}-iamrole-restore"

  # Workload
  was_role_name = "${var.namespace}-iamrole-was"

  # Management
  management_role_name                = "${var.namespace}-iamrole-management"
  management_instance_profile_name    = "${var.namespace}-iamprofile-management"
  management_eks_describe_policy_name = "${var.namespace}-iampolicy-management-eks-describe"
  management_eks_cluster_arn          = "arn:${data.aws_partition.current.partition}:eks:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:cluster/${var.namespace}-eks"

  cluster_admin_secret_arns = compact([var.rds_secret_arn, var.rds_master_secret_arn])

  # Platform 관리자 접근
  cluster_admin_user_name              = "${var.namespace}-cluster-admin"
  cluster_admin_operations_policy_name = "${var.namespace}-iampolicy-cluster-admin-operations"
  platform_admin_role_name             = "${var.namespace}-iamrole-platform-admin"
  platform_admin_assume_policy_name    = "${var.namespace}-iampolicy-platform-admin-assume"
  platform_admin_describe_policy_name  = "${var.namespace}-iampolicy-platform-admin-eks-describe"
  platform_admin_ssm_policy_name       = "${var.namespace}-iampolicy-platform-admin-ssm"
  management_instance_name             = "${var.namespace}-ec2-management"
  management_instance_arn_pattern      = "arn:${data.aws_partition.current.partition}:ec2:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:instance/*"
  platform_admin_ssm_arn_prefix        = "arn:${data.aws_partition.current.partition}:ssm:${data.aws_region.current.region}"

  # 관리자가 이미지를 pull, push 할 ECR 저장소 (shared 스택에서 생성)
  cluster_admin_ecr_repository_arns = [
    for name in ["aws-3-web", "aws-3-was"] :
    "arn:${data.aws_partition.current.partition}:ecr:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:repository/${name}"
  ]
}
