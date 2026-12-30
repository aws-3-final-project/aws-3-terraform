variable "namespace" {
  description = "리소스 이름 접두사"
  type        = string
}

variable "rds_secret_arn" {
  description = "RDS 관리자 시크릿 ARN"
  type        = string
  default     = null
}

variable "rds_secret_kms_key_arn" {
  description = "RDS Proxy가 시크릿을 복호화할 때 사용할 KMS 키 ARN"
  type        = string
  default     = null
}

variable "app_secret_names" {
  description = "External Secrets Operator 가 읽을 앱 Secret 이름 목록"
  type        = list(string)
  default     = []
}
