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

variable "subnet_ids" {
  description = "EKS 컨트롤 플레인에 사용할 서로 다른 가용 영역의 프라이빗 애플리케이션 서브넷 ID"
  type        = list(string)

  validation {
    condition     = length(distinct(var.subnet_ids)) >= 2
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

variable "management_security_group_id" {
  description = "EKS 프라이빗 API 접근을 허용할 Management EC2 보안 그룹 ID"
  type        = string
  default     = null
}

variable "eks_access_admin_principals" {
  description = "EKS 클러스터 관리자 권한을 부여할 Platform IAM 역할 ARN 집합"
  type        = set(string)
  nullable    = false

  validation {
    condition = length(var.eks_access_admin_principals) >= 1 && alltrue([
      for arn in var.eks_access_admin_principals : can(regex("^arn:[a-z0-9-]+:iam::[0-9]{12}:role/[A-Za-z0-9+=,.@_/-]+$", arn))
    ])
    error_message = "Platform 관리자 IAM 역할 ARN을 최소 한 개 지정해야 합니다."
  }
}

variable "eks_node_role_arn" {
  description = "Custom NodeClass가 사용할 EKS Auto Mode 노드 IAM 역할 ARN"
  type        = string
}

variable "management_role_arn" {
  description = "EKS 클러스터 관리자 권한을 부여할 Management EC2 IAM 역할 ARN"
  type        = string
  default     = null
}
