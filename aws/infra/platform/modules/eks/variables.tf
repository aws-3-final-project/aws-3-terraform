variable "namespace" {
  description = "리소스 이름 접두사"
  type        = string
}

variable "eks_version" {
  description = "EKS 클러스터의 Kubernetes 버전"
  type        = string
  default     = "1.36"
}

variable "eks_cluster_role_arn" {
  description = "EKS 컨트롤 플레인에 연결할 IAM 역할 ARN"
  type        = string
}

variable "private_app_subnet_ids" {
  description = "EKS 컨트롤 플레인에 사용할 서로 다른 가용 영역의 프라이빗 애플리케이션 서브넷 ID"
  type        = list(string)

  validation {
    condition     = length(distinct(var.private_app_subnet_ids)) >= 2
    error_message = "EKS 클러스터에는 최소 두 개의 서브넷 ID가 필요합니다."
  }
}

variable "service_ipv4_cidr" {
  description = "Kubernetes Service에 할당할 IPv4 CIDR 블록"
  type        = string
  default     = "172.20.0.0/16"
}

variable "vpc_id" {
  description = "EKS API 및 노드 보안 그룹을 생성할 VPC ID"
  type        = string
}

variable "eks_node_role_arn" {
  description = "Custom NodeClass가 사용할 EKS Auto Mode 노드 IAM 역할 ARN"
  type        = string
}

variable "log_retention_days" {
  description = "EKS 컨트롤 플레인 로그의 CloudWatch 보존 기간(일)"
  type        = number
  default     = 30
}

variable "public_access_cidrs" {
  description = "퍼블릭 API에 접속을 허용할 관리자 IP 대역(/32 권장). 빈 목록이면 퍼블릭 API를 닫는다"
  type        = list(string)
  default     = []
  nullable    = false
}

variable "platform_admin_user_arn" {
  description = "EKS 관리자 접근에 사용할 Platform Admin IAM 사용자 ARN"
  type        = string
  nullable    = false
}

variable "was_role_arn" {
  description = "WAS Pod Identity에 연결할 IAM 역할 ARN"
  type        = string
  nullable    = false
}

variable "grafana_role_arn" {
  description = "Grafana Pod Identity에 연결할 IAM 역할 ARN"
  type        = string
  nullable    = false
}

variable "external_secrets_role_arn" {
  description = "External Secrets Operator Pod Identity에 연결할 IAM 역할 ARN"
  type        = string
  nullable    = false
}

variable "loki_role_arn" {
  description = "Loki Pod Identity에 연결할 IAM 역할 ARN"
  type        = string
  nullable    = false
}
