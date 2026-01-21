terraform {
  required_version = ">= 1.0"

  required_providers {
    scaleway = {
      source  = "scaleway/scaleway"
      version = "~> 2.49"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

provider "scaleway" {
  # Credentials are automatically loaded from environment variables:
  # - SCW_ACCESS_KEY
  # - SCW_SECRET_KEY
  # - SCW_DEFAULT_PROJECT_ID
  # - SCW_DEFAULT_REGION (default: fr-par)
  # - SCW_DEFAULT_ZONE (default: fr-par-1)
}
