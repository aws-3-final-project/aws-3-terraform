# tflint 설정 (aws/ 전용)
# CI / 로컬: aws/ 폴더에서
#   tflint --init --config "$PWD/.tflint.hcl"
#   tflint --recursive --config "$PWD/.tflint.hcl"

config {
  # aws/infra/<영역>/modules/ 를 불러오는 aws/infra/<영역> 에서 모듈 내부 값까지 검사
  call_module_type = "local"
}

# terraform 기본 규칙 (미사용 변수/locals, 타입 없는 variable 등)
plugin "terraform" {
  enabled = true
  preset  = "recommended"
}

# AWS 규칙 (없는 인스턴스 타입, 잘못된 값 등)
plugin "aws" {
  enabled = true
  version = "0.50.0"
  source  = "github.com/terraform-linters/tflint-ruleset-aws"
}
