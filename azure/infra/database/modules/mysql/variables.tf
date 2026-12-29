variable "name" { type = string }
variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "private_dns_zone_id" { type = string }
variable "delegated_subnet_id" { type = string }
variable "tags" { type = map(string) }
variable "ha_enabled" { type = bool }
variable "restore_mode" { type = bool }
variable "password_version" { type = number }

variable "admin_password" {
  type      = string
  nullable  = false
  sensitive = true
  ephemeral = true
}

variable "identity_id" { type = string }
variable "entra_admin_login" { type = string }
variable "entra_admin_object_id" { type = string }
variable "tenant_id" { type = string }
