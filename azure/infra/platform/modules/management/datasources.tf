# 관리 VM 이 AKS 에 접속할 때 쓰는 Managed Identity 조회
#   CI 에 역할 부여 권한이 없어 Identity 와 AKS 접속 권한은 azure-bootstrap 에서 만듦
data "azurerm_user_assigned_identity" "mgmt_vm" {
  name                = local.vm_identity_name
  resource_group_name = var.resource_group_name
}
