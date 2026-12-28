# Pod 의 ServiceAccount 에 적을 Client ID (aws-3-deploy 의 values-aks)
output "was_identity_client_id" {
  description = "WAS Managed Identity Client ID"
  value       = module.iam.was_identity_client_id
}

output "grafana_identity_client_id" {
  description = "Grafana Managed Identity Client ID"
  value       = module.iam.grafana_identity_client_id
}

output "external_secrets_identity_client_id" {
  description = "External Secrets Operator Managed Identity Client ID"
  value       = module.iam.external_secrets_identity_client_id
}

output "loki_identity_client_id" {
  description = "Loki Managed Identity Client ID"
  value       = module.iam.loki_identity_client_id
}

output "cert_manager_identity_client_id" {
  description = "cert-manager Managed Identity Client ID"
  value       = module.iam.cert_manager_identity_client_id
}

output "db_restore_identity_client_id" {
  description = "DB Restore Job Managed Identity Client ID"
  value       = module.iam.db_restore_identity_client_id
}

# Storage 를 만드는 영역(monitoring, failback)에서 역할을 줄 때 사용
output "loki_identity_principal_id" {
  description = "Loki Managed Identity Principal ID"
  value       = module.iam.loki_identity_principal_id
}

output "db_restore_identity_principal_id" {
  description = "DB Restore Job Managed Identity Principal ID"
  value       = module.iam.db_restore_identity_principal_id
}

# MySQL 서버에 연결할 Managed Identity
#   Principal ID 는 Entra 관리자가 조회 권한을 승인할 때 사용
output "mysql_identity_id" {
  description = "MySQL Managed Identity ID"
  value       = module.iam.mysql_identity_id
}

output "mysql_identity_principal_id" {
  description = "MySQL Managed Identity Principal ID"
  value       = module.iam.mysql_identity_principal_id
}
