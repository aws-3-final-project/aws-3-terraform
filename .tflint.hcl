# tflint 설정 (저장소 전체 공통)
# CI: tflint --recursive --config "$(pwd)/.tflint.hcl"
# 로컬: 저장소 루트에서 tflint --init 후 위와 같은 명령 실행

config {
  # modules/ 를 불러오는 envs/* 에서 모듈 내부 값까지 검사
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
