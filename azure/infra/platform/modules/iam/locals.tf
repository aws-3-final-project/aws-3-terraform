locals {
  # AKS
  aks_cluster_identity_name = "${var.namespace}-id-aks-cluster"
  aks_node_identity_name    = "${var.namespace}-id-aks-node"

  # Database
  mysql_identity_name = "${var.namespace}-id-mysql"

  # Workload
  was_identity_name              = "${var.namespace}-id-was"
  grafana_identity_name          = "${var.namespace}-id-grafana"
  external_secrets_identity_name = "${var.namespace}-id-external-secrets"
  loki_identity_name             = "${var.namespace}-id-loki"
  cert_manager_identity_name     = "${var.namespace}-id-cert-manager"
  db_restore_identity_name       = "${var.namespace}-id-db-restore"
}
