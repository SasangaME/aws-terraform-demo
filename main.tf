module "s3_bucket" {
  source = "./s3"

  bucket_name = "demo-bucket-sasanga-dev"
  environment = "Dev"
  tags = {
    "Project" = "AWS Terraform Demo"
    "Owner"   = "Sasanga"
  }
}

module "iam_role" {
  source = "./iam"

  # We pass the bucket ARN from the S3 module to the IAM module
  bucket_arn          = module.s3_bucket.bucket_arn
  role_name           = "backend-demo-s3-access"
  assume_role_service = "ec2.amazonaws.com"
}
