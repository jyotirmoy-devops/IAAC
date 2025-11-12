output "s3_bucket_arn" {
  description = "ARN of the created S3 bucket (if any)"
  value       = try(module.s3[0].bucket_arn, "")
}

output "ec2_instance_ids" {
  description = "IDs of EC2 instances created (if any)"
  value       = try(module.ec2[0].instance_ids, [])
}
