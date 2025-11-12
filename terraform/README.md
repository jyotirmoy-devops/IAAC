Terraform teaching example: EC2 + S3

Overview
========

This folder contains a compact Terraform project intended for teaching Infrastructure as Code concepts using AWS. It demonstrates:

- Providers and required versions
- Variables, defaults, and tfvars
- Locals and tag composition
- Modules (reusable `modules/ec2` and `modules/s3`)
- count / conditional creation
- basic resource lifecycle and tagging
- outputs and the `try()` function
- backend configuration notes (S3 + DynamoDB)

Quick start
-----------

1. Install Terraform 1.0+
2. Configure AWS credentials (environment or `~/.aws/credentials`)
3. Copy `terraform/terraform.tfvars.example` to `terraform/terraform.tfvars` and edit as needed.
4. Run:

   terraform init
   terraform plan
   terraform apply

Notes
-----

- This example keeps remote backend commented out by default. For team workflows, enable the S3 + DynamoDB backend in `backend.tf`.
- The modules are simple and intentionally verbose for learning. They are safe defaults but not production hardened.
