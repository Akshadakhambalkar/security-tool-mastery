provider "aws" {
  region = "ap-south-1"
}

resource "aws_s3_bucket" "security_test" {
  bucket = "ak-security-test-bucket-2026"

  tags = {
    Name = "Security-Test-Bucket"
  }
}

resource "aws_s3_bucket_public_access_block" "security_test" {
  bucket = aws_s3_bucket.security_test.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}
