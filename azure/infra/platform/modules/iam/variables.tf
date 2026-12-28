variable "namespace" {
  description = "리소스 이름 접두사"
  type        = string
}

variable "resource_group_name" {
  description = "Managed Identity를 만들 리소스 그룹"
  type        = string
}

variable "location" {
  description = "Managed Identity를 만들 Region"
  type        = string
}

variable "tags" {
  description = "리소스 태그"
  type        = map(string)
}

variable "private_app_subnet_id" {
  description = "AKS 노드를 배치할 Private Application Subnet ID"
  type        = string
}

variable "lb_public_ip_id" {
  description = "로드 밸런서용 Public IP ID"
  type        = string
}

variable "acr_id" {
  description = "노드가 이미지를 받을 ACR ID"
  type        = string
}

variable "resource_group_id" {
  description = "Grafana가 지표를 조회할 리소스 그룹 ID"
  type        = string
}

variable "key_vault_id" {
  description = "External Secrets Operator가 읽을 Key Vault ID"
  type        = string
}
