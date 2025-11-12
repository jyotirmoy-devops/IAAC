variable "project" {
  description = "Project name used for tagging"
  type        = string
  default     = "iaac-demo"
}

variable "environment" {
  description = "Deployment environment (dev/stage/prod)"
  type        = string
  default     = "dev"
}

variable "create_ec2" {
  description = "Whether to create EC2 instances via module"
  type        = bool
  default     = true
}

variable "create_s3" {
  description = "Whether to create S3 bucket via module"
  type        = bool
  default     = true
}
