variable "dr_enabled" {
  description = "DR 복원부터 AWS 복귀 검증까지 true 유지. false로 변경 후 apply하면 Azure DB가 삭제된다."
  type        = bool
  default     = true
}

variable "state_storage_account_name" {
  type    = string
  default = null
  validation {
    condition     = !var.dr_enabled || try(length(trimspace(var.state_storage_account_name)) > 0, false)
    error_message = "DR 활성화 시 network state의 Storage Account 이름이 필요합니다."
  }
}

variable "mysql_admin_secret_name" {
  description = "Key Vault에 수동 백업한 RDS 관리자 JSON 시크릿 이름. RDS 재생성 시 확인한다."
  type        = string
  default     = "db-c0435320-c7bb-43e7-ac61-11a6970f8373"
}

variable "mysql_password_version" {
  description = "기존 Azure DB에 갱신한 Key Vault 암호를 반영할 때 증가시킨다."
  type        = number
  default     = 1
}

variable "mysql_ha_enabled" {
  description = "true면 General Purpose와 영역 중복 HA, false면 시험용 B2s."
  type        = bool
  default     = true
}

variable "mysql_restore_mode" {
  description = "MySQL Shell로 덤프를 적재할 때만 local_infile을 허용한다."
  type        = bool
  default     = true
}

variable "mysql_entra_admin" {
  description = "MySQL Entra ID 관리자 그룹. 서버당 1개만 등록할 수 있고 구성원 모두 DB 관리자가 된다."
  type = object({
    login     = string
    object_id = string
  })
  default = {
    login     = "kdt6-aws3-final-prod-cluster-admin"
    object_id = "78758d3d-e919-4fb5-8e1d-fc2012751270"
  }
}
