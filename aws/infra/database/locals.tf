locals {
  org       = "kdt6"
  project   = "aws3-final"
  env       = "prod"
  namespace = "${local.org}-${local.project}-${local.env}" # 예: kdt6-aws3-final-prod

  # network
  network = {
    vpc_id                   = data.terraform_remote_state.network.outputs.vpc_id
    private_db_subnet_ids    = data.terraform_remote_state.network.outputs.private_db_subnet_ids
    private_app_subnet_cidrs = data.terraform_remote_state.network.outputs.private_app_subnet_cidrs
  }

  # RDS
  rds = {
    engine         = "MYSQL"
    engine_version = "8.4"
    instance       = "db.t4g.small"
    db_name        = "vitapet"

    # Account
    master_username = "admin"
    username        = "vitapet"

    # Storage
    base_storage = 20
    max_storage  = 100
    storage_type = "gp3"

    # Availability & Backup
    multi_az       = true
    rds_autobackup = 7

    # RDS Proxy
    idle_client_timeout          = 1800
    max_connections_percent      = 80
    max_idle_connections_percent = 40
  }
}
