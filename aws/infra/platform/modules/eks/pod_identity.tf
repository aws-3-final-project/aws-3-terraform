# WAS 파드에 RDS Proxy 접속용 IAM 역할 연결
resource "aws_eks_pod_identity_association" "was" {
  cluster_name    = aws_eks_cluster.this.name
  namespace       = "vitapet"
  service_account = "was"
  role_arn        = var.was_role_arn
}

# Grafana 파드에 CloudWatch 조회용 IAM 역할 연결
resource "aws_eks_pod_identity_association" "grafana" {
  cluster_name    = aws_eks_cluster.this.name
  namespace       = "monitoring"
  service_account = "grafana" # aws-3-deploy Grafana SA 이름과 맞출 것
  role_arn        = var.grafana_role_arn
}

# External Secrets Operator 파드에 Secrets Manager 읽기용 IAM 역할 연결
resource "aws_eks_pod_identity_association" "external_secrets" {
  cluster_name    = aws_eks_cluster.this.name
  namespace       = "external-secrets"
  service_account = "external-secrets" # aws-3-deploy argocd/app-external-secrets.yaml (releaseName external-secrets)
  role_arn        = var.external_secrets_role_arn
}

# Loki 파드에 로그 버킷 접근용 IAM 역할 연결
resource "aws_eks_pod_identity_association" "loki" {
  cluster_name    = aws_eks_cluster.this.name
  namespace       = "monitoring"
  service_account = "loki" # aws-3-deploy Loki SA 이름과 맞출 것
  role_arn        = var.loki_role_arn
}
