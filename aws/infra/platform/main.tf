# platform: EKS Cluster 및 Node IAM Role
#   modules/<이름> 에 모듈로 만들고 여기서 불러씀
#   네트워크 값은 data.terraform_remote_state.network.outputs 로 넘김 (datasources.tf)
#   database state 는 참조하지 않음 (서로 참조하면 어느 쪽도 먼저 만들 수 없음)

# 앱 Secret 은 shared 로 옮겼다 (shared/modules/secrets). 여기서는 state 에서만 빼고 지우지 않는다
#   shared/secrets_import.tf 와 짝. apply 가 끝나면 이 블록은 지워도 된다
removed {
  from = module.secrets

  lifecycle {
    destroy = false
  }
}

# 백업 / 복원 Role 은 backup 으로 옮겼다 (backup/modules/iam). 여기서는 state 에서만 빼고 지우지 않는다
#   backup/iam_import.tf 와 짝. backup 까지 apply 가 끝나면 이 블록들은 지워도 된다
removed {
  from = module.iam.aws_iam_role.backup

  lifecycle {
    destroy = false
  }
}

removed {
  from = module.iam.aws_iam_role_policy_attachment.backup

  lifecycle {
    destroy = false
  }
}

removed {
  from = module.iam.aws_iam_role.restore

  lifecycle {
    destroy = false
  }
}

removed {
  from = module.iam.aws_iam_role_policy_attachment.restore

  lifecycle {
    destroy = false
  }
}

module "iam" {
  source = "./modules/iam"

  namespace              = local.namespace
  rds_secret_arn         = one(flatten([for db in data.aws_db_instance.rds : db.master_user_secret[*].secret_arn]))
  rds_proxy_resource_id  = var.lookup_rds_proxy ? regex(":db-proxy:(prx-[A-Za-z0-9]+)$", data.aws_db_proxy.rds_app[0].arn)[0] : null
  rds_db_username        = one(data.aws_db_instance.rds[*].master_username)
  rds_secret_kms_key_arn = one([for key in data.aws_kms_key.rds_master : key.arn if key.key_manager == "CUSTOMER"])
  app_secret_names       = local.app_secret_names
}

module "eks" {
  source = "./modules/eks"

  namespace   = local.namespace
  eks_version = local.eks_version

  # Network
  vpc_id                 = data.terraform_remote_state.network.outputs.vpc_id
  private_app_subnet_ids = data.terraform_remote_state.network.outputs.private_app_subnet_ids
  service_ipv4_cidr      = local.eks_service_ipv4_cidr
  public_access_cidrs    = local.eks_public_access_cidrs

  # IAM
  eks_cluster_role_arn      = module.iam.eks_cluster_role_arn
  eks_node_role_arn         = module.iam.eks_node_role_arn
  platform_admin_user_arn   = data.aws_iam_user.cluster_admin.arn # aws-3-bootstrap 에서 생성
  was_role_arn              = module.iam.was_role_arn
  grafana_role_arn          = module.iam.grafana_role_arn
  external_secrets_role_arn = module.iam.external_secrets_role_arn
  loki_role_arn             = module.iam.loki_role_arn
}
