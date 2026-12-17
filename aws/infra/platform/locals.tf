locals {
  org       = "kdt6"
  project   = "aws3-final"
  env       = "prod"
  namespace = "${local.org}-${local.project}-${local.env}" # 예: kdt6-aws3-final-prod

  # Database IAM 조회 대상
  secret_name     = "kdt6-aws3-final-prod-rds-app"
  rds_proxy_name  = "kdt6-aws3-final-prod-rds-proxy"
  rds_db_username = "vitapet"

  # EKS 클러스터 설정
  eks_version           = "1.36"
  eks_service_ipv4_cidr = "172.20.0.0/16"
}
