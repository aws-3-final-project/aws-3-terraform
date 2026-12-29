variable "namespace" {
  description = "리소스 이름 접두사"
  type        = string
}

variable "resource_group_name" {
  description = "Managed Identity가 있는 리소스 그룹"
  type        = string
}
