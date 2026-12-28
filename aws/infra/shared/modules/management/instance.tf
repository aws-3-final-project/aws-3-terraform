# SSM으로 접속하는 프라이빗 관리 인스턴스 생성
resource "aws_instance" "this" {
  ami                         = data.aws_ami.amazon_linux_2023.id
  instance_type               = "t3.micro"
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [aws_security_group.this.id]
  iam_instance_profile        = aws_iam_instance_profile.this.name
  associate_public_ip_address = false

  root_block_device {
    volume_type = "gp3"
    volume_size = 20
    encrypted   = true
  }

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  user_data = <<-EOT
    #!/bin/bash
    set -euo pipefail
    systemctl enable --now amazon-ssm-agent
    dnf install -y mariadb105
  EOT

  tags = {
    Name = local.instance_name
  }

  # SSM 권한이 연결된 뒤 부팅
  depends_on = [aws_iam_role_policy_attachment.ssm]

  # AMI 갱신으로 인한 기존 관리용 EC2 교체 방지
  lifecycle {
    ignore_changes = [ami]
  }
}
