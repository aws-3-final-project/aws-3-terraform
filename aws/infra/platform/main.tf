# platform: EKS Cluster 및 Node IAM Role
#   modules/<이름> 에 모듈로 만들고 여기서 불러씀
#   네트워크 값은 data.terraform_remote_state.network.outputs 로 넘김 (datasources.tf)
#   database state 는 참조하지 않음 (서로 참조하면 어느 쪽도 먼저 만들 수 없음)

module "iam" {
  source = "./modules/iam"

  namespace              = local.namespace
  rds_secret_arn         = one(data.aws_secretsmanager_secret.rds_app[*].arn)
  rds_master_secret_arn  = one(flatten([for db in data.aws_db_instance.rds : db.master_user_secret[*].secret_arn]))
  rds_proxy_resource_id  = var.lookup_rds_proxy ? regex(":db-proxy:(prx-[A-Za-z0-9]+)$", data.aws_db_proxy.rds_app[0].arn)[0] : null
  rds_db_username        = local.rds_db_username
  rds_secret_kms_key_arn = one([for key in data.aws_kms_key.rds_app : key.arn if key.key_manager == "CUSTOMER"])
}

module "management" {
  source = "./modules/management"

  namespace             = local.namespace
  vpc_id                = data.terraform_remote_state.network.outputs.vpc_id
  subnet_id             = data.terraform_remote_state.network.outputs.private_app_subnet_ids_by_az["ap-northeast-2a"]
  instance_profile_name = module.iam.management_instance_profile_name
}

module "eks" {
  source = "./modules/eks"

  namespace   = local.namespace
  eks_version = local.eks_version

  # Network
  vpc_id                 = data.terraform_remote_state.network.outputs.vpc_id
  private_app_subnet_ids = data.terraform_remote_state.network.outputs.private_app_subnet_ids
  service_ipv4_cidr      = local.eks_service_ipv4_cidr

  # IAM
  eks_cluster_role_arn    = module.iam.eks_cluster_role_arn
  eks_node_role_arn       = module.iam.eks_node_role_arn
  platform_admin_role_arn = module.iam.platform_admin_role_arn
  platform_admin_user_arn = module.iam.platform_admin_user_arn
  was_role_arn            = module.iam.was_role_arn

  # Management
  management_role_arn          = module.iam.management_role_arn
  management_security_group_id = module.management.security_group_id
}
