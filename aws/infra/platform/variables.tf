variable "lookup_rds_secret" {
  description = "기존 RDS 앱 시크릿의 메타데이터 조회 여부"
  type        = bool
  default     = true
  nullable    = false
}

variable "lookup_rds_proxy" {
  description = "기존 RDS Proxy 조회 여부"
  type        = bool
  default     = true
  nullable    = false
}
