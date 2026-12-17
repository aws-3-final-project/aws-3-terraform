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
  management_role_name             = "${var.namespace}-iamrole-management"
  management_instance_profile_name = "${var.namespace}-iamprofile-management"
}
