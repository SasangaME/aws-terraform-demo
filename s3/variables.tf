variable "bucket_name" {
  description = "name of the demo s3 bucket"
  type        = string
}

variable "environment" {
  description = "environment name"
  type        = string
  default     = "Dev"
}

variable "tags" {
  description = "tags to be added to the s3 bucket"
  type        = map(string)
  default = {
    Name        = "demo-bucket"
    Environment = "Dev"
  }
}
