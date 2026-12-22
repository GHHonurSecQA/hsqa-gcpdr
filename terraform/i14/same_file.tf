resource "aws_s3_bucket" "i14_one" {
  bucket = "hsqa-i14-one-fabricated"
}

# Every setting off: the finding must be shown here, not on the bucket.
resource "aws_s3_bucket_public_access_block" "i14_one" {
  bucket                  = aws_s3_bucket.i14_one.id
  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}
