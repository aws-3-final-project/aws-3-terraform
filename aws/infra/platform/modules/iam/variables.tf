variable "namespace" {
  description = "리소스 이름 접두사"
  type        = string
}

variable "rds_secret_arn" {
  description = "RDS Proxy가 읽을 Secrets Manager 시크릿의 ARN"
  type        = string
  default     = null
}

variable "rds_master_secret_arn" {
  description = "RDS가 관리하는 관리자 시크릿의 ARN"
  type        = string
  default     = null
}

variable "rds_secret_kms_key_arn" {
  description = "RDS Proxy가 시크릿을 복호화할 때 사용할 KMS 키 ARN"
  type        = string
  default     = null
}

variable "rds_proxy_resource_id" {
  description = "WAS의 IAM DB 인증을 허용할 RDS Proxy 리소스 ID"
  type        = string
  default     = null
}

variable "rds_db_username" {
  description = "WAS가 IAM 인증으로 접속할 데이터베이스 사용자 이름"
  type        = string
  default     = null
}
