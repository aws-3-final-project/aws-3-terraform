terraform {
  required_version = "~> 1.17.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  # Remote state: 팀원/CI가 같은 state를 공유
  # TODO: bucket 이름을 실제 생성한 S3 버킷으로 변경 (버킷은 버전 관리 활성화 권장)
  backend "s3" {
    bucket       = "CHANGE-ME-kdt6-aws3-final-tfstate"
    key          = "aws-3-terraform/terraform.tfstate"
    region       = "ap-northeast-2"
    encrypt      = true
    use_lockfile = true # S3 네이티브 state 잠금 (DynamoDB 불필요)
  }
}

provider "aws" {
  region = "ap-northeast-2"

  default_tags {
    tags = {
      Organization = local.org
      Project      = local.project
      ManagedBy    = "Terraform"
    }
  }
}
