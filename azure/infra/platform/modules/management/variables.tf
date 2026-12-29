variable "namespace" {
  description = "리소스 이름 접두사"
  type        = string
}

variable "resource_group_name" {
  description = "Bastion과 관리 VM을 만들 리소스 그룹"
  type        = string
}

variable "location" {
  description = "Bastion과 관리 VM을 만들 Region"
  type        = string
}

variable "tags" {
  description = "리소스 태그"
  type        = map(string)
}

variable "bastion_subnet_id" {
  description = "Azure Bastion Subnet ID"
  type        = string
}

variable "private_mgmt_subnet_id" {
  description = "관리 VM을 배치할 Private Management Subnet ID"
  type        = string
}

variable "vm_size" {
  description = "관리 VM 크기"
  type        = string
}

variable "admin_ssh_public_key" {
  description = "관리 VM 기본 계정의 SSH 공개 키 (평소 로그인은 Entra ID 사용)"
  type        = string
}

variable "kubernetes_version" {
  description = "관리 VM에 설치할 kubectl 버전 (AKS와 같은 버전)"
  type        = string
}
