# monitoring: 운영 모니터링 리소스 (CloudWatch 알람, 대시보드, 알림 등)
#   EKS / RDS 를 data source 로 읽으므로 aws-deploy 에서 platform, database 다음에 실행됨
#   리소스는 ./modules/<이름> 에 모듈로 만들고 여기서 불러씀

# 로그 저장 버킷 (Loki 등)
#   platform 의 Loki 역할이 이 이름으로 ARN 을 만듦. 바꾸면 platform/modules/iam/locals.tf 도 고친다
module "s3" {
  source = "./modules/s3"

  log_bucket_name = "${local.namespace}-s3-log-852138520988"
}
