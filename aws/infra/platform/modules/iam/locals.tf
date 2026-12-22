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
  was_role_name     = "${var.namespace}-iamrole-was"
  grafana_role_name = "${var.namespace}-iamrole-grafana"

  external_secrets_role_name = "${var.namespace}-iamrole-external-secrets"

  # Loki (버킷은 shared/modules/s3 에서 생성)
  loki_role_name  = "${var.namespace}-iamrole-loki"
  loki_bucket_arn = "arn:${data.aws_partition.current.partition}:s3:::${var.namespace}-s3-loki-${data.aws_caller_identity.current.account_id}"
}
