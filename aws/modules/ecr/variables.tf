variable "repository_names" {
  description = "만들 ECR 저장소 이름. 앱 GitHub 저장소 이름과 같아야 함 (CI 의 ECR push Role 이 이 이름에만 push 가능)"
  type        = set(string)
}

variable "keep_image_count" {
  description = "저장소마다 남길 최근 이미지 개수. 넘으면 오래된 것부터 삭제"
  type        = number
  default     = 30
}

variable "force_delete" {
  description = "true 면 이미지가 남아 있어도 저장소를 삭제"
  type        = bool
  default     = false
}
