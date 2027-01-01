resource "azurerm_storage_account" "dr" {
  name                     = var.name
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_kind             = "StorageV2"
  account_tier             = "Standard"
  account_replication_type = "ZRS"
  access_tier              = "Hot"

  https_traffic_only_enabled      = true
  min_tls_version                 = "TLS1_2"
  allow_nested_items_to_be_public = false
  shared_access_key_enabled       = false
  default_to_oauth_authentication = true

  blob_properties {
    versioning_enabled = true
  }

  tags = var.tags

  lifecycle {
    prevent_destroy = true
  }
}

resource "azurerm_storage_container" "dr" {
  for_each = toset(["dr-inbound", "dr-outbound"])

  name                  = each.key
  storage_account_id    = azurerm_storage_account.dr.id
  container_access_type = "private"

  lifecycle {
    prevent_destroy = true
  }
}

resource "azurerm_storage_management_policy" "dr" {
  storage_account_id = azurerm_storage_account.dr.id

  rule {
    name    = "dr-cold-after-30-days"
    enabled = true

    filters {
      blob_types   = ["blockBlob"]
      # DataSync가 Azure Cold 계층을 지원하지 않아 수신용 컨테이너에만 적용
      prefix_match = ["${azurerm_storage_container.dr["dr-inbound"].name}/"]
    }

    actions {
      base_blob {
        tier_to_cold_after_days_since_creation_greater_than = 30
      }

      # Azure는 이전 버전이 된 날이 아니라 해당 버전의 생성일을 기준으로 한다.
      version {
        tier_to_cold_after_days_since_creation_greater_than = 30
      }
    }
  }
}
