resource "random_id" "bucket" {
  byte_length = 4
}

resource "minio_s3_bucket" "bucket" {
  bucket         = "wolk-demo-${random_id.bucket.hex}"
  acl            = "private"
  object_locking = false
}

output "bucket_name" {
  value = minio_s3_bucket.bucket.bucket
}
