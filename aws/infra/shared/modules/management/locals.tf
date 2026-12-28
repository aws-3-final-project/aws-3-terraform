locals {
  # cluster-admin IAM 정책이 이 Name 태그로 SSM 접속을 허용하므로 변경 금지
  instance_name = "${var.namespace}-ec2-management"

  security_group_name   = "${var.namespace}-sg-management"
  role_name             = "${var.namespace}-iamrole-management"
  instance_profile_name = "${var.namespace}-iamprofile-management"
}
