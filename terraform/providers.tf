variable "region" {
  description = "AWS region to create resources in"
  type        = string
  default     = "us-east-1"
}

variable "profile" {
  description = "AWS CLI profile to use (optional). If empty, SDK default credential chain is used."
  type        = string
  default     = ""
}

provider "aws" {
  region = var.region
  # Use profile only when provided (teaches conditional settings)
  dynamic "shared_credentials_file" {
    for_each = var.profile != "" ? [1] : []
    content {
      # This is illustrative; most users will rely on environment or shared credentials
    }
  }
  # The profile can be passed via environment AWS_PROFILE or configured here using aliasing.
}
