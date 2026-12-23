variable "name" {
  description = "레지스트리 이름. Azure 전체에서 유일해야 하고 영문·숫자만 가능"
  type        = string
}

variable "resource_group_name" {
  description = "레지스트리를 만들 리소스 그룹"
  type        = string
}

variable "location" {
  description = "레지스트리를 만들 Region"
  type        = string
}

variable "sku" {
  description = "Basic / Standard / Premium. Private Endpoint 는 Premium 만 가능"
  type        = string
  default     = "Basic"
}

variable "repository_names" {
  description = "이미지를 정리할 저장소 이름. 저장소는 첫 push 때 자동으로 생김"
  type        = set(string)
}

variable "keep_image_count" {
  description = "저장소마다 남길 최근 이미지 개수. 넘으면 오래된 것부터 삭제"
  type        = number
  default     = 30
}

variable "tags" {
  description = "리소스 태그"
  type        = map(string)
}
