# network state 의 output 을 읽기만 함
#   network 를 main 에서 처음 apply 한 뒤 주석을 해제 (state 가 없을 때 읽으면 plan 이 실패함)
#   사용: data.terraform_remote_state.network.outputs.<이름>
#
# variable "state_storage_account_name" {
#   description = "state Storage Account 이름 (CI 가 TF_VAR_state_storage_account_name 으로 넘김)"
#   type        = string
# }
#
# data "terraform_remote_state" "network" {
#   backend = "azurerm"
#
#   config = {
#     storage_account_name = var.state_storage_account_name
#     container_name       = "tfstate"
#     key                  = "aws-3-terraform/prod/network/terraform.tfstate" # network/providers.tf 의 key 와 같아야 함
#     use_azuread_auth     = true
#   }
# }
