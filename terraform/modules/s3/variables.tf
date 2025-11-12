variable "bucket_name" {
  description = "The name of the S3 bucket to create"
  type        = string
}

variable "acl" {
  description = "The canned ACL to apply"
  type        = string
  default     = "private"
}

variable "versioning" {
  description = "Enable bucket versioning"
  type        = bool
  default     = true
}

variable "sse_algorithm" {
  description = "Server-side encryption algorithm"
  type        = string
  default     = "AES256"
}

variable "lifecycle_prefix" {
  description = "Prefix for lifecycle rule"
  type        = string
  default     = ""
}

variable "lifecycle_expiration_days" {
  description = "Days until object expiration (lifecycle rule)"
  type        = number
  default     = 365
}

variable "tags" {
  description = "Tags to apply to the bucket"
  type        = map(string)
  default     = {}
}
