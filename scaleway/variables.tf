variable "project_id" {
  description = "Your Scaleway project ID"
  type        = string
  default     = null # Uses SCW_DEFAULT_PROJECT_ID if not set
}

variable "region" {
  description = "Scaleway region for resources"
  type        = string
  default     = "fr-par"
}
