locals {
  org       = "kdt6"
  project   = "aws3-final"
  env       = "prod"
  namespace = "${local.org}-${local.project}-${local.env}" # 예: kdt6-aws3-final-prod

  # Database IAM 조회 대상
  rds_proxy_name = "kdt6-aws3-final-prod-rds-proxy"

  # EKS 클러스터 설정
  eks_version           = "1.36"
  eks_service_ipv4_cidr = "172.20.0.0/16"

  # 관리자 PC에서 kubectl · helm-bootstrap 으로 접속할 퍼블릭 IP (/32). 비우면 퍼블릭 API를 닫는다
  #   IP가 바뀌면 여기를 고치고 apply 한다. 확인: curl https://checkip.amazonaws.com
  eks_public_access_cidrs = [
    "203.234.10.108/32",
  ]

  # External Secrets Operator 가 읽을 앱 Secret 이름 (shared/modules/secrets 에서 생성)
  #   shared state 를 읽지 않고 이름으로 ARN 을 만든다: shared 와 apply 순서가 엮이지 않게
  app_secret_names = [
    "${local.namespace}-secret-was-keys",
    "${local.namespace}-secret-redis-auth",
    "${local.namespace}-secret-grafana-admin",
    "${local.namespace}-secret-alertmanager-slack",
  ]
}
