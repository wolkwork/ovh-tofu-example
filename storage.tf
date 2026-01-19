resource "random_id" "bucket" {
  byte_length = 4
}

resource "ovh_cloud_project_storage" "bucket" {
  service_name = var.service_name
  region_name  = "GRA"
  name         = "wolk-demo-${random_id.bucket.hex}"
}

output "bucket_name" {
  value = ovh_cloud_project_storage.bucket.name
}
