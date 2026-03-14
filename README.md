# AWS Terraform Demo

A hands-on learning project for Infrastructure as Code (IaC) using Terraform.

## About This Project

This repository contains practical examples and demonstrations of Terraform configurations, progressing from basic concepts to AWS infrastructure provisioning. The project is organized into multiple modules and directories. Each module contains its own dedicated README detailing specific implementation details, resources, and configurations.

## Project Structure

```
aws-terraform-demo/
├── main.tf                # Root module invoking sub-modules (e.g., s3)
├── provider.tf            # AWS Provider configuration
├── .gitignore             # Git ignore file, configured to ignore secret variables (*secret*.tfvars)
├── local/                 # Local provider examples
│   └── file-creation/     # Basic file creation example
├── iam/                   # AWS IAM role / policy configurations (Detailed documentation in iam/README.md)
├── s3/                    # S3 bucket module (Detailed documentation in s3/README.md)
└── README.md              # This file
```

## Getting Started

### Prerequisites

- [Terraform](https://www.terraform.io/downloads) >= 1.0 installed
- Basic command line knowledge
- AWS CLI and credentials configured (e.g., `aws configure --profile dev`)

### Basic Terraform Workflow

1. **Write** configuration files (`.tf`) or populate module variables in `*secret*.tfvars` or `terraform.tfvars`.
2. **Initialize** the working directory
   ```bash
   terraform init
   ```
3. **Plan** changes to see what will happen
   ```bash
   terraform plan
   ```
4. **Apply** changes to create/update infrastructure
   ```bash
   terraform apply
   ```
5. **Destroy** resources when done
   ```bash
   terraform destroy
   ```

## Learning Path

This project is organized to help you learn Terraform progressively:

1. **Local Resources** - Start with local file operations to understand Terraform basics.
2. **AWS Resources** - Cloud infrastructure provisioning. 
   - Check the [S3 Module](./s3/README.md) for a comprehensive example of a securely configured S3 bucket with features like Versioning, CORS, and Lifecycle Management.
   - Check the [IAM Module](./iam/README.md) for creating robust IAM roles and strict granular S3 bucket access policies.

## Best Practices Implemented

- Modularized approach (e.g., separating the S3 resources into a reusable module)
- Separating variable definitions (`variables.tf`) and using `.tfvars` for values.
- Explicit `.gitignore` setup preventing credential leaks via `*secret*.tfvars`.
- Descriptive variable names using `snake_case`.

## Resources

- [Official Terraform Documentation](https://www.terraform.io/docs)
- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [Terraform Best Practices](https://www.terraform-best-practices.com/)

## License

Educational and demonstration purposes.
