variable "state_storage_account_name" {
  description = "state Storage Account 이름 (CI 가 TF_VAR_state_storage_account_name 으로 넘김)"
  type        = string
}

# 리소스 그룹은 수동으로 만들어 둔 것을 읽기만 함
data "azurerm_resource_group" "this" {
  name = "${local.org}-${local.project}-rg"
}

# network state 의 output 을 읽기만 함 (여기서 apply 해도 네트워크는 바뀌지 않음)
#   사용: data.terraform_remote_state.network.outputs.<이름>
data "terraform_remote_state" "network" {
  backend = "azurerm"

  config = {
    storage_account_name = var.state_storage_account_name
    container_name       = "tfstate"
    key                  = "aws-3-terraform/prod/network/terraform.tfstate" # network/providers.tf 의 key 와 같아야 함
    use_azuread_auth     = true
  }
}

# shared state 의 output 을 읽기만 함 (ACR, Key Vault)
#   사용: data.terraform_remote_state.shared.outputs.<이름>
data "terraform_remote_state" "shared" {
  backend = "azurerm"

  config = {
    storage_account_name = var.state_storage_account_name
    container_name       = "tfstate"
    key                  = "aws-3-terraform/prod/shared/terraform.tfstate" # shared/providers.tf 의 key 와 같아야 함
    use_azuread_auth     = true
  }
}
