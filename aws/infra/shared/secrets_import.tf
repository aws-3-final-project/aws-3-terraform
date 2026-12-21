# platform state 에서 옮겨 온 Secret (platform/main.tf 의 removed 블록과 짝)
#   Secret 과 이미 넣은 값은 그대로 두고 state 만 옮긴다. apply 가 끝나면 이 파일은 지워도 된다
import {
  to = module.secrets.aws_secretsmanager_secret.was_keys
  id = "arn:aws:secretsmanager:ap-northeast-2:852138520988:secret:kdt6-aws3-final-prod-secret-was-keys-i83TfR"
}

import {
  to = module.secrets.aws_secretsmanager_secret.redis_auth
  id = "arn:aws:secretsmanager:ap-northeast-2:852138520988:secret:kdt6-aws3-final-prod-secret-redis-auth-F8WljQ"
}
