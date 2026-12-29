# Pod 에 Managed Identity 연결 (AWS 의 modules/eks/pod_identity.tf 와 같은 역할)
#   subject: system:serviceaccount:<namespace>:<ServiceAccount 이름>. 한 글자라도 다르면 인증 실패

# External Secrets Operator 파드에 Key Vault 읽기용 Managed Identity 연결
resource "azurerm_federated_identity_credential" "external_secrets" {
  name                      = "aks-external-secrets"
  user_assigned_identity_id = var.external_secrets_identity_id
  issuer                    = azurerm_kubernetes_cluster.this.oidc_issuer_url
  subject                   = "system:serviceaccount:external-secrets:external-secrets" # aws-3-deploy External Secrets SA 이름과 맞출 것
  audience                  = ["api://AzureADTokenExchange"]
}

# Grafana 파드에 Azure Monitor 조회용 Managed Identity 연결
resource "azurerm_federated_identity_credential" "grafana" {
  name                      = "aks-grafana"
  user_assigned_identity_id = var.grafana_identity_id
  issuer                    = azurerm_kubernetes_cluster.this.oidc_issuer_url
  subject                   = "system:serviceaccount:monitoring:grafana" # aws-3-deploy Grafana SA 이름과 맞출 것
  audience                  = ["api://AzureADTokenExchange"]
}

# WAS 파드에 MySQL 접속용 Managed Identity 연결
resource "azurerm_federated_identity_credential" "was" {
  name                      = "aks-was"
  user_assigned_identity_id = var.was_identity_id
  issuer                    = azurerm_kubernetes_cluster.this.oidc_issuer_url
  subject                   = "system:serviceaccount:vitapet:was" # aws-3-deploy WAS SA 이름과 맞출 것
  audience                  = ["api://AzureADTokenExchange"]
}
