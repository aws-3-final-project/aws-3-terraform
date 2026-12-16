# tflint 설정 (azure/ 전용)
# CI / 로컬: azure/ 폴더에서
#   tflint --init --config "$PWD/.tflint.hcl"
#   tflint --recursive --config "$PWD/.tflint.hcl"

config {
  # azure/infra/<영역>/modules/ 를 불러오는 azure/infra/<영역> 에서 모듈 내부 값까지 검사
  call_module_type = "local"
}

# terraform 기본 규칙 (미사용 변수/locals, 타입 없는 variable 등)
plugin "terraform" {
  enabled = true
  preset  = "recommended"
}

# Azure 규칙 (없는 VM 크기, 잘못된 값 등)
plugin "azurerm" {
  enabled = true
  version = "0.33.0"
  source  = "github.com/terraform-linters/tflint-ruleset-azurerm"
}
