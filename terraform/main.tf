// Example: create an S3 bucket and an EC2 via modules.

module "s3" {
  source = "./modules/s3"
  count  = var.create_s3 ? 1 : 0

  bucket_name = "${local.name_prefix}-bucket"
  tags        = local.common_tags
}

module "ec2" {
  source = "./modules/ec2"
  count  = var.create_ec2 ? 1 : 0

  instance_count = 1
  instance_type  = "t3.micro"
  tags            = local.common_tags
}
