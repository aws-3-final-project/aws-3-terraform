locals {
  backup_role_name  = "${var.namespace}-iamrole-backup"
  restore_role_name = "${var.namespace}-iamrole-restore"
}
