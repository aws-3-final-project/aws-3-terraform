# network state 의 output 을 읽기만 함 (여기서 apply 해도 네트워크는 바뀌지 않음)
data "terraform_remote_state" "network" {
  backend = "s3"

  config = {
    bucket = "kdt6-aws3-final-tfstate-852138520988"
    key    = "aws-3-terraform/prod/network/terraform.tfstate" # network/providers.tf 의 key 와 같아야 함
    region = "ap-northeast-2"
  }
}

# EKS API 보안 그룹 (platform/modules/eks 에서 생성, 이름으로 조회)
data "aws_security_group" "eks_api" {
  name   = "${local.namespace}-sg-eks-api"
  vpc_id = data.terraform_remote_state.network.outputs.vpc_id
}
