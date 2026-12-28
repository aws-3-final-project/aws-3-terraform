# shared: 다른 영역과 무관한 공용 리소스 (ACR)

# 앱 이미지 저장소
#   저장소 이름은 AWS ECR 과 같음 (aws-3-was, aws-3-web)
module "acr" {
  source = "./modules/acr"

  name                = "${replace(local.namespace, "-", "")}acr" # 이름에 '-' 를 쓸 수 없음
  resource_group_name = data.azurerm_resource_group.this.name
  location            = data.azurerm_resource_group.this.location
  sku                 = "Premium" # AKS 가 Private Endpoint 로 이미지를 받으려면 Premium 이어야 함

  repository_names = ["aws-3-was", "aws-3-web"]

  tags = local.tags
}

# Key Vault
module "key_vault" {
  source = "./modules/key-vault"

  name                = "${replace(local.namespace, "-", "")}kv" # 이름에 '-' 를 쓸 수 없음
  resource_group_name = data.azurerm_resource_group.this.name
  location            = data.azurerm_resource_group.this.location

  tags = local.tags
}