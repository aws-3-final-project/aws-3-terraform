# backup: AWS Backup 실행 역할, 백업 볼트, RDS, 로그 S3, Prometheus EBS 백업 계획 및 대상, DR용 S3
#   백업 대상(EKS / RDS)이 먼저 있어야 하므로 aws-deploy 에서 platform, database 다음에 실행됨
#   리소스는 ./modules/<이름> 에 모듈로 만들고 여기서 불러씀
module "iam" {
  source = "./modules/iam"

  namespace = local.namespace
}

module "backup" {
  source = "./modules/backup"

  namespace       = local.namespace
  backup_role_arn = module.iam.backup_role_arn
  rds_arn_pattern = local.rds_arn_pattern
  ebs_arn_pattern = local.ebs_arn_pattern
  log_bucket_name = local.log_bucket_name
  partition       = data.aws_partition.current.partition
}

# Azure 전환 및 AWS 복귀용 파일을 저장한다.
module "s3" {
  source = "./modules/s3"

  dr_bucket_name = local.dr_bucket_name
}
