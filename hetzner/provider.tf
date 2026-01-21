terraform {
  required_version = ">= 1.0"

  required_providers {
    # Note: hcloud provider does not support Object Storage
    # Using MinIO provider for S3-compatible bucket management
    # See: https://docs.hetzner.com/storage/object-storage/getting-started/creating-a-bucket-minio-terraform/
    minio = {
      source  = "aminueza/minio"
      version = "3.3.0"  # Pinned per Hetzner docs - newer versions may have compatibility issues
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

provider "minio" {
  minio_server   = "${var.location}.your-objectstorage.com"
  minio_user     = var.access_key
  minio_password = var.secret_key
  minio_region   = var.location
  minio_ssl      = true
}
