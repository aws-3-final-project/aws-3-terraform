# 관리 VM용 네트워크 인터페이스 생성 (Public IP 없음, 접속은 Bastion 으로만)
resource "azurerm_network_interface" "mgmt" {
  name                = local.vm_nic_name
  resource_group_name = var.resource_group_name
  location            = var.location

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.private_mgmt_subnet_id
    private_ip_address_allocation = "Dynamic"
  }

  tags = var.tags
}

# 프라이빗 AKS API 에 접속할 관리 VM 생성
resource "azurerm_linux_virtual_machine" "mgmt" {
  name                  = local.vm_name
  resource_group_name   = var.resource_group_name
  location              = var.location
  size                  = var.vm_size
  network_interface_ids = [azurerm_network_interface.mgmt.id]

  # 기본 계정. 평소에는 Entra ID 로 로그인하고 이 키는 비상용
  admin_username                  = local.vm_admin_username
  disable_password_authentication = true

  admin_ssh_key {
    username   = local.vm_admin_username
    public_key = var.admin_ssh_public_key
  }

  # SystemAssigned: Entra ID 로그인 확장이 사용 / UserAssigned: AKS 접속용
  identity {
    type         = "SystemAssigned, UserAssigned"
    identity_ids = [data.azurerm_user_assigned_identity.mgmt_vm.id]
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "StandardSSD_LRS"
  }

  # Ubuntu 24.04 LTS
  source_image_reference {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
    version   = "latest"
  }

  tags = var.tags
}

# 관리 VM 에 Azure CLI, kubectl, kubelogin 설치
#   VM 의 custom_data 는 바꾸면 VM 이 다시 만들어지므로 확장으로 설치
#   설치 로그: /var/lib/waagent/custom-script/download/0/
resource "azurerm_virtual_machine_extension" "tools" {
  name                       = "install-tools"
  virtual_machine_id         = azurerm_linux_virtual_machine.mgmt.id
  publisher                  = "Microsoft.Azure.Extensions"
  type                       = "CustomScript"
  type_handler_version       = "2.1"
  auto_upgrade_minor_version = true

  settings = jsonencode({
    script = base64encode(<<-EOT
      #!/bin/bash
      set -euo pipefail
      umask 022
      export DEBIAN_FRONTEND=noninteractive

      # 첫 부팅 설정이 끝난 뒤 설치
      cloud-init status --wait || true

      # Azure CLI
      curl -fsSL --retry 5 https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor --yes -o /usr/share/keyrings/microsoft-azure-cli.gpg
      echo "deb [arch=amd64 signed-by=/usr/share/keyrings/microsoft-azure-cli.gpg] https://packages.microsoft.com/repos/azure-cli/ noble main" > /etc/apt/sources.list.d/azure-cli.list
      apt-get -o DPkg::Lock::Timeout=600 update
      apt-get -o DPkg::Lock::Timeout=600 install -y azure-cli

      # kubectl, kubelogin (/usr/local/bin)
      KUBECTL_VERSION=$(curl -fsSL --retry 5 https://dl.k8s.io/release/stable-${var.kubernetes_version}.txt)
      az aks install-cli --client-version "$KUBECTL_VERSION"
    EOT
    )
  })

  tags = var.tags
}

# Entra ID 로 관리 VM 에 SSH 로그인하는 확장 설치
#   로그인 권한(Virtual Machine Administrator Login)은 코드에서 주지 않음
resource "azurerm_virtual_machine_extension" "entra_login" {
  name                       = "AADSSHLoginForLinux"
  virtual_machine_id         = azurerm_linux_virtual_machine.mgmt.id
  publisher                  = "Microsoft.Azure.ActiveDirectory"
  type                       = "AADSSHLoginForLinux"
  type_handler_version       = "1.0"
  auto_upgrade_minor_version = true

  tags = var.tags

  # 둘 다 apt 를 쓰므로 도구 설치가 끝난 뒤 설치
  depends_on = [azurerm_virtual_machine_extension.tools]
}
