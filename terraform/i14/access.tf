# The bucket is in bucket.tf; what fails is set here.


resource "aws_s3_bucket_public_access_block" "i14_two" {
  bucket                  = aws_s3_bucket.i14_two.id
  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}
