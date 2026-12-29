# azure-bootstrap/aks-identity.tf 의 이름과 같아야 함
locals {
  aks_cluster_identity_name = "${var.namespace}-aks"
  aks_node_identity_name    = "${var.namespace}-aks-kubelet"

  # Pod 용
  external_secrets_identity_name = "${var.namespace}-external-secrets"
  grafana_identity_name          = "${var.namespace}-grafana"
  was_identity_name              = "${var.namespace}-was"
}
