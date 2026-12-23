# backup: AWS Backup (지금은 백업 / 복원용 IAM Role 만 있음. Vault, 백업 계획은 추가 전)
#   백업 대상(EKS / RDS)이 먼저 있어야 하므로 aws-deploy 에서 platform, database 다음에 실행됨
#   리소스는 ./modules/<이름> 에 모듈로 만들고 여기서 불러씀
module "iam" {
  source = "./modules/iam"

  namespace = local.namespace
}
