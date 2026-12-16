terraform {
  required_version = "~> 1.17.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  # Remote state: 팀원/CI가 같은 state를 공유
  # 버킷은 aws-bootstrap/ 에서 생성 (terraform output state_bucket_name)
  backend "s3" {
    bucket = "kdt6-aws3-final-tfstate-852138520988"
    # 폴더를 나누기 전의 key 를 그대로 사용 (운영 VPC 가 이 state 에 있음)
    # 바꾸면 빈 state 를 보게 되어 VPC 를 새로 만드는 plan 이 나옴
    key          = "aws-3-terraform/prod/terraform.tfstate"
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
      Environment  = local.env
      ManagedBy    = "Terraform"
    }
  }
}
