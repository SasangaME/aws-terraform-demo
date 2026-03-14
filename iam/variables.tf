variable "bucket_arn" {
  description = "The ARN of the S3 bucket to grant access to"
  type        = string
}

variable "role_name" {
  description = "The name of the IAM role"
  type        = string
  default     = "backend-s3-access-role"
}

variable "assume_role_service" {
  description = "The AWS service that can assume this role (e.g., ec2.amazonaws.com, lambda.amazonaws.com)"
  type        = string
  default     = "ec2.amazonaws.com"
}
