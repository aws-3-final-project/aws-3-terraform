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

data "aws_secretsmanager_secret" "rds_app" {
  count = var.lookup_rds_secret ? 1 : 0

  name = local.secret_name
}

# RDS가 관리하는 관리자 시크릿의 ARN만 조회한다.
data "aws_db_instance" "rds" {
  count = var.lookup_rds_secret ? 1 : 0

  db_instance_identifier = "${local.namespace}-rds"
}

data "aws_db_proxy" "rds_app" {
  count = var.lookup_rds_proxy ? 1 : 0

  name = local.rds_proxy_name
}

data "aws_kms_key" "rds_app" {
  count = try(trimspace(data.aws_secretsmanager_secret.rds_app[0].kms_key_id) != "", false) ? 1 : 0

  key_id = data.aws_secretsmanager_secret.rds_app[0].kms_key_id
}
