# Azure 전환 및 AWS 복귀용 데이터 저장 버킷
resource "aws_s3_bucket" "dr" {
  bucket = var.dr_bucket_name

  tags = {
    Name = var.dr_bucket_name
  }
}

# 퍼블릭 액세스 차단
resource "aws_s3_bucket_public_access_block" "dr" {
  bucket = aws_s3_bucket.dr.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# 기본 암호화 (SSE-S3)
resource "aws_s3_bucket_server_side_encryption_configuration" "dr" {
  bucket = aws_s3_bucket.dr.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# 버저닝. 덮어쓰거나 지운 DR 파일을 이전 버전으로 남겨 복구할 수 있게 한다
resource "aws_s3_bucket_versioning" "dr" {
  bucket = aws_s3_bucket.dr.id

  versioning_configuration {
    status = "Enabled"
  }
}

# 기본 S3 Standard로 업로드한 객체는 생성 후 30일이 지나면 Glacier Instant Retrieval로 전환한다.
resource "aws_s3_bucket_lifecycle_configuration" "dr" {
  bucket = aws_s3_bucket.dr.id

  rule {
    id     = "dr-glacier-instant-after-30-days"
    status = "Enabled"

    # 128 KiB 미만의 파일도 전환하고 빈 폴더 표시는 제외한다.
    filter {
      object_size_greater_than = 0
    }

    transition {
      days          = 30
      storage_class = "GLACIER_IR"
    }

    # 이전 버전은 S3가 해당 버전이 이전 버전으로 바뀐 날부터 계산한다.
    noncurrent_version_transition {
      noncurrent_days = 30
      storage_class   = "GLACIER_IR"
    }
  }

  depends_on = [aws_s3_bucket_versioning.dr]
}
