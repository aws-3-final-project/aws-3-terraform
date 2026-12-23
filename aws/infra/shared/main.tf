# shared: 다른 영역과 무관한 공용 리소스 (ECR, Route 53, ACM, Secrets Manager, S3)

# 앱 이미지 저장소
#   이름에 namespace 를 붙이지 않음: 앱 CI 의 ECR push Role(aws-3-bootstrap)이 이 이름에만 push 할 수 있음
module "ecr" {
  source = "./modules/ecr"

  repository_names = ["aws-3-was", "aws-3-web"]
}

# 서비스 도메인 Hosted Zone (가비아 등록 도메인)
module "route53" {
  source = "./modules/route53"

  domain_name = "vitapet.site"

  # Envoy Gateway NLB (aws-3-deploy 의 Gateway vitapet-gw)
  service_lb_tags = {
    "service.eks.amazonaws.com/stack" = "envoy-gateway-system/envoy-vitapet-vitapet-gw-b4b624eb"
  }
}

# 서비스 도메인 인증서 (vitapet.site + *.vitapet.site, Route 53 DNS 검증)
module "acm" {
  source = "./modules/acm"

  name        = "${local.namespace}-acm-vitapet"
  domain_name = "vitapet.site"
  zone_id     = module.route53.zone_id
}

# 앱 비밀 값 Secret (was-keys · redis-auth · grafana-admin). 값은 CLI 로 한 번 넣는다
module "secrets" {
  source = "./modules/secrets"

  namespace = local.namespace
}

# 로그 저장 버킷 (Loki 등)
#   platform 의 Loki 역할이 이 이름으로 ARN 을 만듦. 바꾸면 platform/modules/iam/locals.tf 도 고친다
module "s3" {
  source = "./modules/s3"

  log_bucket_name = "${local.namespace}-s3-log-852138520988"
}
