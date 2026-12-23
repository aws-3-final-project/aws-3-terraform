# platform state 에서 옮겨 온 백업 / 복원 Role (platform/main.tf 의 removed 블록과 짝)
#   Role 은 그대로 두고 state 만 옮긴다. apply 가 끝나면 이 파일은 지워도 된다
import {
  to = module.iam.aws_iam_role.backup
  id = "kdt6-aws3-final-prod-iamrole-backup"
}

import {
  to = module.iam.aws_iam_role_policy_attachment.backup
  id = "kdt6-aws3-final-prod-iamrole-backup/arn:aws:iam::aws:policy/service-role/AWSBackupServiceRolePolicyForBackup"
}

import {
  to = module.iam.aws_iam_role.restore
  id = "kdt6-aws3-final-prod-iamrole-restore"
}

import {
  to = module.iam.aws_iam_role_policy_attachment.restore
  id = "kdt6-aws3-final-prod-iamrole-restore/arn:aws:iam::aws:policy/service-role/AWSBackupServiceRolePolicyForRestores"
}
