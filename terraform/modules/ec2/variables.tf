variable "instance_count" {
  description = "Number of instances to create"
  type        = number
  default     = 1
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "subnet_id" {
  description = "Subnet ID to launch instance in"
  type        = string
  default     = ""
}

variable "vpc_id" {
  description = "VPC ID for the security group"
  type        = string
  default     = ""
}

variable "ssh_allowed_cidrs" {
  description = "List of CIDR blocks allowed to SSH"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "user_data" {
  description = "Optional user-data script"
  type        = string
  default     = "#!/bin/bash\necho Hello from Terraform > /var/tmp/iaac.txt"
}

variable "tags" {
  description = "Tags for resources"
  type        = map(string)
  default     = {}
}

variable "name_prefix" {
  description = "Name prefix for resources"
  type        = string
  default     = "iaac"
}

variable "prevent_destroy" {
  description = "If true, protect instances from accidental destroy"
  type        = bool
  default     = false
}
