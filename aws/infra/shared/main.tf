# shared: 공용 리소스 (ECR, Route 53, ACM, Secrets Manager, 관리용 EC2)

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

  # Azure LB 고정 IP (azure/infra/network 의 output lb_public_ip_address)
  azure_lb_ip = "20.214.116.1"
}

# 서비스 도메인 인증서 (vitapet.site + *.vitapet.site, Route 53 DNS 검증)
module "acm" {
  source = "./modules/acm"

  name        = "${local.namespace}-acm-vitapet"
  domain_name = "vitapet.site"
  zone_id     = module.route53.zone_id
}

# 앱 비밀 값 Secret (was-keys · redis-auth · grafana-admin · alertmanager-slack). 값은 CLI 로 한 번 넣는다
module "secrets" {
  source = "./modules/secrets"

  namespace = local.namespace
}

# SSM 접속용 관리 EC2
module "management" {
  source = "./modules/management"

  namespace                 = local.namespace
  vpc_id                    = data.terraform_remote_state.network.outputs.vpc_id
  subnet_id                 = data.terraform_remote_state.network.outputs.private_app_subnet_ids_by_az["ap-northeast-2a"]
  eks_api_security_group_id = data.aws_security_group.eks_api.id
}
