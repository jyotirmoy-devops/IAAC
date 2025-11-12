/*
  Backend configuration example. We do NOT enable a remote backend by default to keep
  the example simple. For teaching, uncomment and edit the following to use an S3
  backend with state locking via DynamoDB.

  Example:
  terraform {
    backend "s3" {
      bucket         = "my-terraform-state-bucket"
      key            = "iaac/example/terraform.tfstate"
      region         = "us-east-1"
      dynamodb_table = "my-terraform-locks"
      encrypt        = true
    }
  }
*/
