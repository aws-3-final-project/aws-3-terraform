variable "namespace" {
  description = "리소스 이름 접두사"
  type        = string
}

variable "resource_group_name" {
  description = "AKS를 만들 리소스 그룹"
  type        = string
}

variable "location" {
  description = "AKS를 만들 Region"
  type        = string
}

variable "tags" {
  description = "리소스 태그"
  type        = map(string)
}

variable "kubernetes_version" {
  description = "AKS 클러스터의 Kubernetes 버전"
  type        = string
}

variable "private_app_subnet_id" {
  description = "노드를 배치할 Private Application Subnet ID"
  type        = string
}

variable "pod_cidr" {
  description = "Pod에 할당할 IPv4 CIDR 블록 (VNet과 별도 대역)"
  type        = string
}

variable "service_cidr" {
  description = "Kubernetes Service에 할당할 IPv4 CIDR 블록"
  type        = string
}

variable "system_node_vm_size" {
  description = "시스템 노드 VM 크기 (4 vCPU 이상, B 시리즈 불가)"
  type        = string
}

variable "system_node_count" {
  description = "시스템 노드 수"
  type        = number
}

variable "cluster_identity_id" {
  description = "AKS Cluster Managed Identity ID"
  type        = string
}

variable "node_identity_id" {
  description = "AKS Node Managed Identity ID"
  type        = string
}

variable "node_identity_client_id" {
  description = "AKS Node Managed Identity Client ID"
  type        = string
}

variable "node_identity_principal_id" {
  description = "AKS Node Managed Identity Principal ID"
  type        = string
}

variable "external_secrets_identity_id" {
  description = "External Secrets Pod에 연결할 Managed Identity ID"
  type        = string
}

variable "grafana_identity_id" {
  description = "Grafana Pod에 연결할 Managed Identity ID"
  type        = string
}

variable "was_identity_id" {
  description = "WAS Pod에 연결할 Managed Identity ID"
  type        = string
}
