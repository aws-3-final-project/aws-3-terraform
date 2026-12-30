# namespace
variable "namespace" {
  description = "리소스 이름 접두사"
  type        = string
}

# network
variable "vpc_id" {
  description = "RDS가 생성될 VPC ID"
  type        = string
}

variable "private_db_subnet_ids" {
  description = "Private DB Subnet ID 목록"
  type        = list(string)
}

variable "private_app_subnet_cidrs" {
  description = "RDS 접근을 허용할 Private app subnet CIDR 목록"
  type        = list(string)
}

# RDS
variable "engine" {
  description = "RDS DB 엔진"
  type        = string
}

variable "engine_version" {
  description = "RDS DB 엔진 버전"
  type        = string
}

variable "instance" {
  description = "RDS 인스턴스 클래스"
  type        = string
}

variable "db_name" {
  description = "초기 생성할 DB 이름"
  type        = string
}

variable "username" {
  description = "RDS 사용자 이름"
  type        = string
}

variable "base_storage" {
  description = "RDS 초기 스토리지 용량(GiB)"
  type        = number
}

variable "max_storage" {
  description = "RDS 스토리지 자동 확장 최대 용량(GiB)"
  type        = number
}

variable "storage_type" {
  description = "RDS DB 스토리지 유형"
  type        = string
}

variable "multi_az" {
  description = "RDS 멀티 AZ 여부"
  type        = bool
}

variable "rds_autobackup" {
  description = "RDS 자동 백업 보관 기간(일)"
  type        = number
}
