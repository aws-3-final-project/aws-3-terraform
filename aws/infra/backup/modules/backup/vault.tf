resource "aws_backup_vault" "vitapet" {
  name = "${var.namespace}-backup-vault"
}