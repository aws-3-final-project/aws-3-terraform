# database: RDS, RDS Proxy (아직 리소스 없음)
#   modules/<이름> 에 모듈로 만들고 여기서 불러씀
#   네트워크 값은 data.terraform_remote_state.network.outputs 로 넘김 (datasources.tf)
#   platform state 는 참조하지 않음. 앱 접근은 EKS 보안 그룹 대신 private_app_subnet_cidrs 로 허용
module "database" {
  source = "./modules"

  # namespace
  namespace = local.namespace

  # network
  vpc_id                   = local.network.vpc_id
  private_db_subnet_ids    = local.network.private_db_subnet_ids
  private_app_subnet_cidrs = local.network.private_app_subnet_cidrs
  management_sg_id         = data.aws_security_group.management.id

  # RDS
  engine         = local.rds.engine
  engine_version = local.rds.engine_version
  instance       = local.rds.instance
  db_name        = local.rds.db_name

  #Account
  master_username = local.rds.master_username
  username        = local.rds.username

  # Storage
  base_storage = local.rds.base_storage
  max_storage  = local.rds.max_storage
  storage_type = local.rds.storage_type

  # Availability & Backup
  multi_az       = local.rds.multi_az
  rds_autobackup = local.rds.rds_autobackup

  # RDS Proxy
  proxy_role_arn               = data.aws_iam_role.rds_proxy.arn
  idle_client_timeout          = local.rds.idle_client_timeout
  max_connections_percent      = local.rds.max_connections_percent
  max_idle_connections_percent = local.rds.max_idle_connections_percent
}