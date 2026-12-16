# state 분리 (1회용): ECR 을 이 state 의 기록에서만 제거. 실제 저장소와 이미지는 그대로 남음
#   shared/migration.tf 와 한 쌍. main 에서 apply 가 끝나면 두 파일을 함께 삭제

removed {
  from = module.ecr

  lifecycle {
    destroy = false
  }
}
