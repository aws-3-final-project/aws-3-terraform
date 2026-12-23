# ECR 과 달리 레지스트리 하나에 저장소를 모두 담음. 저장소는 첫 push 때 자동으로 생김
resource "azurerm_container_registry" "this" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location
  sku                 = var.sku

  admin_enabled = false # 공용 비밀번호 대신 Entra ID 로만 로그인 (push: AcrPush, pull: AcrPull)

  tags = var.tags

  # 레지스트리를 지우면 안의 이미지도 모두 지워짐
  lifecycle {
    prevent_destroy = true
  }
}

# 오래된 이미지 정리 (저장 비용). ECR lifecycle policy 대신 예약 작업으로 실행
resource "azurerm_container_registry_task" "purge" {
  name                  = "purge-old-images"
  container_registry_id = azurerm_container_registry.this.id

  platform {
    os = "Linux"
  }

  encoded_step {
    task_content = yamlencode({
      version = "v1.1.0"
      steps = [{
        cmd = join(" ", concat(
          ["acr purge"],
          [for name in sort(var.repository_names) : "--filter '${name}:.*'"],
          ["--ago 0d --keep ${var.keep_image_count} --untagged"],
        ))
        disableWorkingDirectoryOverride = true
        timeout                         = 3600
      }]
    })
  }

  timer_trigger {
    name     = "daily"
    schedule = "0 18 * * *" # UTC. 매일 03:00 KST
  }

  tags = var.tags
}
