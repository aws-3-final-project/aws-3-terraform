variable "namespace" {
  description = "리소스 이름 접두사"
  type        = string
}

variable "resource_group_name" {
  description = "Managed Identity를 만들 리소스 그룹"
  type        = string
}

variable "location" {
  description = "Managed Identity를 만들 Region"
  type        = string
}

variable "tags" {
  description = "리소스 태그"
  type        = map(string)
}
