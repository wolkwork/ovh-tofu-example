resource "random_id" "bucket" {
  byte_length = 4
}

resource "scaleway_object_bucket" "bucket" {
  name       = "wolk-demo-${random_id.bucket.hex}"
  region     = var.region
  project_id = var.project_id
}

output "bucket_name" {
  value = scaleway_object_bucket.bucket.name
}

output "bucket_endpoint" {
  value = scaleway_object_bucket.bucket.endpoint
}
