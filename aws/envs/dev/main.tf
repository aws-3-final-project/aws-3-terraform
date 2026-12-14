# dev 환경 리소스
#   공통 리소스는 ../../modules/<이름> 에 모듈로 만들고 여기서 불러씀
#   예) module "network" {
#         source    = "../../modules/network"
#         namespace = local.namespace
#       }

# 앱 이미지 저장소
#   이름에 namespace 를 붙이지 않음: 앱 CI 의 ECR push Role(aws-3-bootstrap)이 이 이름에만 push 할 수 있음
module "ecr" {
  source = "../../modules/ecr"

  repository_names = ["aws-3-was", "aws-3-web"]
  force_delete     = true # 본인 계정 테스트 후 destroy 할 때 이미지가 있어도 지워지게
}
