locals {
  org       = "kdt6"
  project   = "aws3-final"
  env       = "prod"
  namespace = "${local.org}-${local.project}-${local.env}" # 예: kdt6-aws3-final-prod

  rds_arn_pattern = "arn:${data.aws_partition.current.partition}:rds:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:db:*"
  ebs_arn_pattern = "arn:${data.aws_partition.current.partition}:ec2:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:volume/*"
  log_bucket_name = "${local.namespace}-s3-log-${data.aws_caller_identity.current.account_id}"
  dr_bucket_name  = "${local.namespace}-s3-backup-${data.aws_caller_identity.current.account_id}"
}
