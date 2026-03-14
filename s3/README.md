# AWS S3 Bucket Module

This Terraform module provisions a secure and fully featured AWS S3 bucket.

## Features

This module configures the following features for the S3 bucket:

* **Bucket Provisioning**: Creates the core S3 bucket and automatically applies environment variables and custom tags.
* **Bucket Ownership Controls**: Enforces `BucketOwnerEnforced` to disable object ACLs, ensuring the bucket owner automatically owns and has full control over every object in the bucket.
* **Public Access Block**: Enhances security by completely blocking all public access (blocks all public ACLs, ignores public ACLs, blocks public policies, and restricts public buckets).
* **Versioning**: Enables bucket versioning to retain multiple variants of objects, protecting against accidental overwrites or deletions.
* **CORS Configuration**: Enables Cross-Origin Resource Sharing (CORS) on the bucket, allowing it to accept cross-origin requests from any origin (`"*"`) for predefined HTTP methods (`GET`, `PUT`, `POST`, `DELETE`, `HEAD`).
* **Lifecycle Rules**: Automates cost optimization with object lifecycle management:
  * Transitions objects to `STANDARD_IA` storage after 30 days.
  * Transitions objects to `GLACIER` storage after 90 days.
  * Expires and permanently deletes objects after 365 days.

## Resources Managed

* `aws_s3_bucket.demo_bucket`
* `aws_s3_bucket_ownership_controls.demo_bucket`
* `aws_s3_bucket_public_access_block.demo_bucket`
* `aws_s3_bucket_versioning.demo_bucket`
* `aws_s3_bucket_cors_configuration.demo_bucket`
* `aws_s3_bucket_lifecycle_configuration.demo_bucket`
