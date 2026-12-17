# WAS 파드에 RDS Proxy 접속용 IAM 역할 연결
resource "aws_eks_pod_identity_association" "was" {
  cluster_name    = aws_eks_cluster.this.name
  namespace       = "vitapet"
  service_account = "was"
  role_arn        = var.was_role_arn
}
