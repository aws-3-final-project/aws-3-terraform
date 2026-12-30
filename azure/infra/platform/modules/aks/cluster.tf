# AKS 클러스터 생성. WEB/WAS 노드는 aws-3-deploy 의 NodePool 로 만들고 여기서는 시스템 노드만 둠
resource "azurerm_kubernetes_cluster" "this" {
  name                = local.cluster_name
  resource_group_name = var.resource_group_name
  location            = var.location
  dns_prefix          = local.cluster_name
  kubernetes_version  = var.kubernetes_version
  sku_tier            = "Standard"

  # 관리자는 Entra ID 로만 로그인하고, 권한은 Azure 역할로 부여
  local_account_disabled = true

  azure_active_directory_role_based_access_control {
    tenant_id          = data.azurerm_client_config.current.tenant_id
    azure_rbac_enabled = true
  }

  # API 는 VNet 안에서만 접속. 주소를 찾는 Private DNS Zone 은 AKS 가 만듦
  private_cluster_enabled             = true # 바꾸면 클러스터가 다시 만들어짐
  private_cluster_public_fqdn_enabled = false
  private_dns_zone_id                 = "System"

  identity {
    type         = "UserAssigned"
    identity_ids = [var.cluster_identity_id]
  }

  # 노드가 ACR 에서 이미지를 받을 때 사용
  kubelet_identity {
    user_assigned_identity_id = var.node_identity_id
    client_id                 = var.node_identity_client_id
    object_id                 = var.node_identity_principal_id
  }

  # AKS 에 꼭 필요한 시스템 노드. 모니터링도 여기서 실행하므로 전용 taint 를 넣지 않음
  default_node_pool {
    name                        = "system"
    temporary_name_for_rotation = "systemtmp" # VM 크기나 존을 바꿀 때 잠시 쓰는 이름
    vm_size                     = var.system_node_vm_size
    node_count                  = var.system_node_count
    zones                       = ["3"] # 앱 노드는 존 1, 2 (aws-3-deploy 의 cluster-aks)
    vnet_subnet_id              = var.private_app_subnet_id
    node_labels                 = { role = "monitoring" } # 모니터링 Pod 의 nodeSelector 와 같은 값

    upgrade_settings {
      max_surge = "10%"
    }

    tags = var.tags
  }

  # 노드 자동 생성(NAP). 기본 NodePool 은 만들지 않음 (EKS 의 node_pools = [] 와 같음)
  node_provisioning_profile {
    mode               = "Auto"
    default_node_pools = "None"
  }

  network_profile {
    network_plugin      = "azure"
    network_plugin_mode = "overlay"
    network_data_plane  = "cilium"
    network_policy      = "cilium"
    pod_cidr            = var.pod_cidr
    service_cidr        = var.service_cidr
    dns_service_ip      = cidrhost(var.service_cidr, 10)
    load_balancer_sku   = "standard"
    outbound_type       = "userAssignedNATGateway" # 만든 뒤에는 바꿀 수 없음
  }

  # Pod 에 Managed Identity 를 연결할 때 필요
  oidc_issuer_enabled       = true
  workload_identity_enabled = true

  tags = var.tags
}
