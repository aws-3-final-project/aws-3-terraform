locals {
  org       = "kdt6"
  project   = "aws3-final"
  env       = "prod"
  namespace = "${local.org}-${local.project}-${local.env}" # 예: kdt6-aws3-final-prod

  # azurerm 에는 default_tags 가 없음 -> 리소스마다 tags = local.tags 로 넘김
  tags = {
    Organization = local.org
    Project      = local.project
    Environment  = local.env
    ManagedBy    = "Terraform"
  }
}
