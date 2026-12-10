locals {
  org       = "kdt6"
  project   = "aws3-final"
  env       = "dev"
  namespace = "${local.org}-${local.project}-${local.env}" # 예: kdt6-aws3-final-dev
}
