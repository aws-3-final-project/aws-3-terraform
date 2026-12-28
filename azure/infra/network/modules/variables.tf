variable "namespace" {
  description = "리소스 이름 접두사"
  type        = string
}

variable "resource_group_name" {
  description = "네트워크 리소스를 만들 리소스 그룹"
  type        = string
}

variable "location" {
  description = "네트워크 리소스를 만들 Region"
  type        = string
}

variable "tags" {
  description = "리소스 태그"
  type        = map(string)
}
