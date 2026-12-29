terraform {
  required_version = "~> 1.17.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.16"
    }
  }

  # Remote state: azure-bootstrap/ 에서 만드는 Storage Account 의 tfstate 컨테이너
  #   storage_account_name 은 구독마다 달라 적지 않음
  #   CI 가 저장소 변수 AZURE_STATE_STORAGE_ACCOUNT 를 init -backend-config 로 넘김
  backend "azurerm" {
    container_name   = "tfstate"
    key              = "aws-3-terraform/prod/shared/terraform.tfstate" # shared 전용 state
    use_azuread_auth = true                                            # Storage Account 키 대신 Entra ID
  }
}

# 인증과 구독은 ARM_* 환경 변수로 받음 (azure-plan.yaml, azure-stack.yaml)
provider "azurerm" {
  storage_use_azuread = true
  features {}
}
