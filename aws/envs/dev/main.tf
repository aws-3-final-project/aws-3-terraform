# dev 환경 리소스
#   공통 리소스는 ../../modules/<이름> 에 모듈로 만들고 여기서 불러씀

module "network" {
  source = "../../modules/network"

  namespace            = local.namespace
  vpc_cidr             = var.network.vpc_cidr
  public_subnets       = var.network.public_subnets
  private_app_subnets  = var.network.private_app_subnets
  private_db_subnets   = var.network.private_db_subnets
  interface_endpoints  = var.network.interface_endpoints
  endpoint_subnet_keys = var.network.endpoint_subnet_keys
}

# 앱 이미지 저장소
#   이름에 namespace 를 붙이지 않음: 앱 CI 의 ECR push Role(aws-3-bootstrap)이 이 이름에만 push 할 수 있음
module "ecr" {
  source = "../../modules/ecr"

  repository_names = ["aws-3-was", "aws-3-web"]
  force_delete     = true # 본인 계정 테스트 후 destroy 할 때 이미지가 있어도 지워지게
}
