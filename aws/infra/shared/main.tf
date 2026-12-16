# shared: 다른 영역과 무관한 공용 리소스 (ECR)

# 앱 이미지 저장소
#   이름에 namespace 를 붙이지 않음: 앱 CI 의 ECR push Role(aws-3-bootstrap)이 이 이름에만 push 할 수 있음
module "ecr" {
  source = "./modules/ecr"

  repository_names = ["aws-3-was", "aws-3-web"]
}
