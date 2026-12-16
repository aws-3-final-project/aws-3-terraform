# state 분리 (1회용): 이미 있는 ECR 을 이 state 로 가져옴. 새로 만들지 않음
#   network/migration.tf 와 한 쌍. main 에서 apply 가 끝나면 두 파일을 함께 삭제

locals {
  migrated_repositories = toset(["aws-3-was", "aws-3-web"])
}

import {
  for_each = local.migrated_repositories
  to       = module.ecr.aws_ecr_repository.this[each.key]
  id       = each.key
}

import {
  for_each = local.migrated_repositories
  to       = module.ecr.aws_ecr_lifecycle_policy.this[each.key]
  id       = each.key
}
