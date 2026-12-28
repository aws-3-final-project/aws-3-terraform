# AKS 클러스터에 연결할 Managed Identity ID
#   역할이 모두 부여된 뒤에 AKS 를 만들도록 depends_on 을 둠
output "aks_cluster_identity_id" {
  description = "AKS Cluster Managed Identity ID"
  value       = azurerm_user_assigned_identity.aks_cluster.id

  depends_on = [
    azurerm_role_assignment.aks_cluster_subnet,
    azurerm_role_assignment.aks_cluster_lb_public_ip,
    azurerm_role_assignment.aks_cluster_node_identity,
  ]
}

# AKS 노드에 연결할 Managed Identity 값 (kubelet_identity 에 3개 모두 필요)
output "aks_node_identity_id" {
  description = "AKS Node Managed Identity ID"
  value       = azurerm_user_assigned_identity.aks_node.id

  depends_on = [
    azurerm_role_assignment.aks_node_acr,
  ]
}

output "aks_node_identity_client_id" {
  description = "AKS Node Managed Identity Client ID"
  value       = azurerm_user_assigned_identity.aks_node.client_id
}

output "aks_node_identity_principal_id" {
  description = "AKS Node Managed Identity Principal ID"
  value       = azurerm_user_assigned_identity.aks_node.principal_id
}

# Pod에 연결할 Managed Identity 값
#   ID 는 Pod 연결(federated credential), Client ID 는 ServiceAccount annotation 에 사용
output "was_identity_id" {
  description = "WAS Managed Identity ID"
  value       = azurerm_user_assigned_identity.was.id
}

output "was_identity_client_id" {
  description = "WAS Managed Identity Client ID"
  value       = azurerm_user_assigned_identity.was.client_id
}

output "grafana_identity_id" {
  description = "Grafana Managed Identity ID"
  value       = azurerm_user_assigned_identity.grafana.id

  depends_on = [
    azurerm_role_assignment.grafana,
  ]
}

output "grafana_identity_client_id" {
  description = "Grafana Managed Identity Client ID"
  value       = azurerm_user_assigned_identity.grafana.client_id
}

output "external_secrets_identity_id" {
  description = "External Secrets Operator Managed Identity ID"
  value       = azurerm_user_assigned_identity.external_secrets.id

  depends_on = [
    azurerm_role_assignment.external_secrets,
  ]
}

output "external_secrets_identity_client_id" {
  description = "External Secrets Operator Managed Identity Client ID"
  value       = azurerm_user_assigned_identity.external_secrets.client_id
}

output "loki_identity_id" {
  description = "Loki Managed Identity ID"
  value       = azurerm_user_assigned_identity.loki.id
}

output "loki_identity_client_id" {
  description = "Loki Managed Identity Client ID"
  value       = azurerm_user_assigned_identity.loki.client_id
}

output "loki_identity_principal_id" {
  description = "Loki Managed Identity Principal ID"
  value       = azurerm_user_assigned_identity.loki.principal_id
}

output "cert_manager_identity_id" {
  description = "cert-manager Managed Identity ID"
  value       = azurerm_user_assigned_identity.cert_manager.id
}

output "cert_manager_identity_client_id" {
  description = "cert-manager Managed Identity Client ID"
  value       = azurerm_user_assigned_identity.cert_manager.client_id
}

output "db_restore_identity_id" {
  description = "DB Restore Job Managed Identity ID"
  value       = azurerm_user_assigned_identity.db_restore.id
}

output "db_restore_identity_client_id" {
  description = "DB Restore Job Managed Identity Client ID"
  value       = azurerm_user_assigned_identity.db_restore.client_id
}

output "db_restore_identity_principal_id" {
  description = "DB Restore Job Managed Identity Principal ID"
  value       = azurerm_user_assigned_identity.db_restore.principal_id
}

# MySQL 서버에 연결할 Managed Identity 값
#   Principal ID 는 Entra 관리자가 조회 권한을 승인할 때 사용
output "mysql_identity_id" {
  description = "MySQL Managed Identity ID"
  value       = azurerm_user_assigned_identity.mysql.id
}

output "mysql_identity_principal_id" {
  description = "MySQL Managed Identity Principal ID"
  value       = azurerm_user_assigned_identity.mysql.principal_id
}
