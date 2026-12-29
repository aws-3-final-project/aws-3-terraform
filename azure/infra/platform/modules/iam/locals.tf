locals {
  aks_cluster_identity_name = "${var.namespace}-id-aks-cluster"
  aks_node_identity_name    = "${var.namespace}-id-aks-node"
}
