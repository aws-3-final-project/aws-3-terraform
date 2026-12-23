# Loki 로그 저장 버킷
resource "aws_s3_bucket" "loki" {
  bucket = var.loki_bucket_name

  tags = {
    Name = var.loki_bucket_name
  }
}

# 퍼블릭 액세스 차단
resource "aws_s3_bucket_public_access_block" "loki" {
  bucket = aws_s3_bucket.loki.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# 기본 암호화 (SSE-S3)
resource "aws_s3_bucket_server_side_encryption_configuration" "loki" {
  bucket = aws_s3_bucket.loki.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
