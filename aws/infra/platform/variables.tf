variable "lookup_rds_secret" {
  description = "기존 RDS 관리자 시크릿 조회 여부"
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
