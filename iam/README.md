# IAM Module

This Terraform module creates an AWS IAM Role tailored for a backend service that requires access to a specific S3 bucket.

## Features

This module provisions the following features:

* **Assume Role Policy (Trust Policy)**: Configures the trust relationship allowing a designated AWS service (by default, `ec2.amazonaws.com`) to assume the role. This can be customized via variables if your backend runs on another service like Lambda or ECS.
* **S3 Access Policy**: Creates a granular IAM policy that grants the exact permissions needed by the backend to interact with the S3 bucket:
  * **Bucket-level access**: `s3:ListBucket`, `s3:GetBucketLocation`
  * **Object-level access**: `s3:PutObject`, `s3:GetObject`, `s3:DeleteObject`
* **Policy Attachment**: Automatically attaches the created S3 Access Policy to the newly provisioned IAM role.

## Usage

This module is designed to accept an S3 bucket ARN (typically exported from the `s3` module) so permissions are dynamically tied to the correct bucket.

```hcl
module "iam_role" {
  source = "./iam"

  # Pass the bucket ARN
  bucket_arn          = module.s3_bucket.bucket_arn
  
  # Optional overrides
  role_name           = "backend-demo-s3-access"
  assume_role_service = "ec2.amazonaws.com"
}
```

## Resources Managed

* `aws_iam_role.backend_role`: The core IAM role.
* `aws_iam_policy.s3_access_policy`: The fine-grained S3 permissions policy.
* `aws_iam_role_policy_attachment.s3_access_attach`: Associates the role and the policy.
* `data.aws_iam_policy_document.assume_role`: Constructs the trust policy document safely.
* `data.aws_iam_policy_document.s3_access`: Constructs the S3 access policy document safely.
