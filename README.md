# AWS Terraform Demo

A hands-on learning project for Infrastructure as Code (IaC) using Terraform.

## About This Project

This repository contains practical examples and demonstrations of Terraform configurations, progressing from basic concepts to AWS infrastructure provisioning. Each subdirectory contains its own README with specific implementation details.

## What is Terraform?

Terraform is an open-source Infrastructure as Code tool created by HashiCorp. It allows you to define and provision infrastructure using a declarative configuration language called HCL (HashiCorp Configuration Language).

### Key Benefits

- **Infrastructure as Code**: Define infrastructure in version-controlled configuration files
- **Cloud Agnostic**: Works with multiple cloud providers (AWS, Azure, GCP, etc.)
- **Declarative**: Describe the desired state, Terraform handles the implementation
- **Plan Before Apply**: Preview changes before making them
- **State Management**: Tracks resources and their current state
- **Reusable**: Create modules for repeatable infrastructure patterns

## Project Structure

```
aws-terraform-demo/
├── local/                  # Local provider examples
│   └── file-creation/     # Basic file creation example
└── README.md              # This file
```

Each section contains its own documentation with specific usage instructions.

## Getting Started

### Prerequisites

- [Terraform](https://www.terraform.io/downloads) >= 1.0 installed
- Basic command line knowledge
- AWS CLI and credentials (for AWS examples)

### Basic Terraform Workflow

1. **Write** configuration files (`.tf`)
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

1. **Local Resources** - Start with local file operations to understand Terraform basics
2. **AWS Resources** - Move to cloud infrastructure provisioning (coming soon)

## Best Practices Implemented

- Separate `variables.tf` for input variables
- Separate `outputs.tf` for output values
- Version constraints in `versions.tf`
- Descriptive variable names using snake_case
- Documentation for all variables and outputs

## Resources

- [Official Terraform Documentation](https://www.terraform.io/docs)
- [HashiCorp Learn](https://learn.hashicorp.com/terraform)
- [Terraform Registry](https://registry.terraform.io/)
- [Terraform Best Practices](https://www.terraform-best-practices.com/)

## License

Educational and demonstration purposes.
