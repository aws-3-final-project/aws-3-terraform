variable "namespace" {
  type = string
}

variable "backup_role_arn" {
  type = string
}

variable "rds_arn_pattern" {
  type = string
}

variable "log_bucket_name" {
  description = "Fluent Bit과 Loki 로그 버킷의 이름 및 Name 태그"
  type        = string
}

variable "partition" {
  type = string
}

variable "ebs_arn_pattern" {
  description = "현재 계정 및 리전의 EBS 볼륨 ARN 패턴"
  type        = string
}
