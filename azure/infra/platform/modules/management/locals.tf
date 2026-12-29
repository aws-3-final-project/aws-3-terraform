locals {
  bastion_name           = "${var.namespace}-bastion"
  bastion_public_ip_name = "${var.namespace}-pip-bastion"
  vm_name                = "${var.namespace}-vm-mgmt"
  vm_nic_name            = "${var.namespace}-nic-mgmt"
  vm_admin_username      = "azureuser"

  # azure-bootstrap 에서 만드는 Identity 의 이름과 같아야 함
  vm_identity_name = "${var.namespace}-mgmt-vm"
}
