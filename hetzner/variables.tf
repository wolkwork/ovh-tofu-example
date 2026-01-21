variable "location" {
  description = "Hetzner datacenter location"
  type        = string
  default     = "fsn1" # Falkenstein, Germany
}

variable "access_key" {
  description = "Hetzner Object Storage access key"
  type        = string
  sensitive   = true
}

variable "secret_key" {
  description = "Hetzner Object Storage secret key"
  type        = string
  sensitive   = true
}
