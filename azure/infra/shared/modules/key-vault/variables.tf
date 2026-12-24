variable "name" {
  description = "Key Vault 이름"
  type        = string
}

variable "resource_group_name" {
  description = "Key Vault를 만들 리소스 그룹"
  type        = string
}

variable "location" {
  description = "Key Vault를 생성할 Region"
  type        = string
}

variable "sku" {
  description = "Key Vault SKU. standard / premium (HSM 보호 키 지원)"
  type        = string
  default     = "standard"
}

variable "tags" {
  description = "리소스 태그"
  type        = map(string)
}
