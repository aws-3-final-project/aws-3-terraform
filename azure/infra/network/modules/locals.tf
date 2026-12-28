locals {
  vnet_cidr = "10.1.0.0/16" # AWS VPC(10.0.0.0/16)와 겹치지 않게 함

  private_app_subnet_cidr      = "10.1.16.0/20"
  private_db_subnet_cidr       = "10.1.2.0/24"
  private_endpoint_subnet_cidr = "10.1.0.0/24"
  private_mgmt_subnet_cidr     = "10.1.1.64/28"
  bastion_subnet_cidr          = "10.1.1.0/26" # Bastion 은 /26 이상이어야 함

  # privatelink.* 는 Azure 가 정한 이름이라 바꿀 수 없음
  private_dns_zones = {
    mysql     = "${var.namespace}.private.mysql.database.azure.com" # mysql.database.azure.com 으로 끝나야 함
    acr       = "privatelink.azurecr.io"
    blob      = "privatelink.blob.core.windows.net"
    key-vault = "privatelink.vaultcore.azure.net"
  }
}
