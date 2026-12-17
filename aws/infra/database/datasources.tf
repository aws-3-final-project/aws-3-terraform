# network state 의 output 을 읽기만 함 (여기서 apply 해도 네트워크는 바뀌지 않음)
#   사용: data.terraform_remote_state.network.outputs.vpc_id
data "terraform_remote_state" "network" {
  backend = "s3"

  config = {
    bucket = "kdt6-aws3-final-tfstate-852138520988"
    key    = "aws-3-terraform/prod/network/terraform.tfstate" # network/providers.tf 의 key 와 같아야 함
    region = "ap-northeast-2"
  }
}

# RDS Proxy IAM Role
data "aws_iam_role" "rds_proxy" {
  name = "${local.namespace}-iamrole-rds-proxy"
}

# Management EC2 Security Group
data "aws_security_group" "management" {
  name   = "${local.namespace}-sg-management"
  vpc_id = local.network.vpc_id
}