# shared: 다른 영역과 무관한 공용 리소스 (ECR, Route 53, ACM, Secrets Manager)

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

# Loki 로그 버킷은 monitoring 으로 옮겼다 (monitoring/modules/s3). 여기서는 state 에서만 빼고 지우지 않는다
#   monitoring/s3_import.tf 와 짝. monitoring 까지 apply 가 끝나면 이 블록은 지워도 된다
removed {
  from = module.s3

  lifecycle {
    destroy = false
  }
}
