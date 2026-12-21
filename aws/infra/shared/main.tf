# shared: 다른 영역과 무관한 공용 리소스 (ECR, Route 53)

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
}

# 서비스 도메인 인증서 (vitapet.site + *.vitapet.site, Route 53 DNS 검증)
module "acm" {
  source = "./modules/acm"

  name        = "${local.namespace}-acm-vitapet"
  domain_name = "vitapet.site"
  zone_id     = module.route53.zone_id
}
