# platform: AKS (Managed Identity 는 azure-bootstrap 에서 만든 것을 조회)
#   modules/<이름> 에 모듈로 만들고 여기서 불러씀
#   네트워크 값은 datasources.tf 로 읽음. database state 는 참조하지 않음

module "iam" {
  source = "./modules/iam"

  namespace           = local.namespace
  resource_group_name = data.azurerm_resource_group.this.name
}

module "aks" {
  source = "./modules/aks"

  namespace           = local.namespace
  resource_group_name = data.azurerm_resource_group.this.name
  location            = "koreacentral" # network 와 같아야 함
  kubernetes_version  = local.aks_version

  # Network
  private_app_subnet_id = data.terraform_remote_state.network.outputs.private_app_subnet_id
  pod_cidr              = local.aks_pod_cidr
  service_cidr          = local.aks_service_cidr

  # System Node
  system_node_vm_size = local.aks_system_node_vm_size
  system_node_count   = local.aks_system_node_count

  # Managed Identity
  cluster_identity_id        = module.iam.aks_cluster_identity_id
  node_identity_id           = module.iam.aks_node_identity_id
  node_identity_client_id    = module.iam.aks_node_identity_client_id
  node_identity_principal_id = module.iam.aks_node_identity_principal_id

  # Pod Identity
  external_secrets_identity_id = module.iam.external_secrets_identity_id
  grafana_identity_id          = module.iam.grafana_identity_id
  was_identity_id              = module.iam.was_identity_id

  tags = local.tags
}

module "management" {
  source = "./modules/management"

  namespace           = local.namespace
  resource_group_name = data.azurerm_resource_group.this.name
  location            = "koreacentral" # network 와 같아야 함

  # Network
  bastion_subnet_id      = data.terraform_remote_state.network.outputs.bastion_subnet_id
  private_mgmt_subnet_id = data.terraform_remote_state.network.outputs.private_mgmt_subnet_id

  # Management VM
  vm_size              = local.mgmt_vm_size
  admin_ssh_public_key = local.mgmt_admin_ssh_public_key
  kubernetes_version   = local.aks_version

  tags = local.tags
}
