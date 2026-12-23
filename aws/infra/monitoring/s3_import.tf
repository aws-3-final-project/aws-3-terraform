# shared state 에서 옮겨 온 Loki 로그 버킷 (shared/main.tf 의 removed 블록과 짝)
#   버킷과 로그는 그대로 두고 state 만 옮긴다. apply 가 끝나면 이 파일은 지워도 된다
import {
  to = module.s3.aws_s3_bucket.loki
  id = "kdt6-aws3-final-prod-s3-loki-852138520988"
}

import {
  to = module.s3.aws_s3_bucket_public_access_block.loki
  id = "kdt6-aws3-final-prod-s3-loki-852138520988"
}

import {
  to = module.s3.aws_s3_bucket_server_side_encryption_configuration.loki
  id = "kdt6-aws3-final-prod-s3-loki-852138520988"
}
