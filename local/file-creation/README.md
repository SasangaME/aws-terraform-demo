# Local File Creation Example

A basic Terraform example that demonstrates fundamental concepts by creating a local file.

## Purpose

This example is designed to help you understand Terraform basics without requiring cloud provider credentials:
- Resource definitions
- Variable usage
- Outputs
- Provider configuration
- Basic Terraform workflow

## What This Does

Creates a simple text file (`cat.txt`) with customizable content using the `local_file` resource.

## Files

- **main.tf** - Defines the `local_file` resource
- **variables.tf** - Declares the `cat_name` input variable
- **versions.tf** - Specifies Terraform and provider version requirements
- **outputs.tf** - Exports the file path and content

## Configuration

### Variables

| Name | Type | Default | Description |
|------|------|---------|-------------|
| `cat_name` | string | `"Ollie"` | Name of the cat to write to the file |

### Outputs

| Name | Description |
|------|-------------|
| `cat_file_path` | Path to the created cat file |
| `cat_file_content` | Content of the cat file |

## Usage

### Initialize Terraform

Download and install the required provider:

```bash
terraform init
```

### Preview Changes

See what Terraform will create:

```bash
terraform plan
```

### Apply Configuration

Create the file with default values:

```bash
terraform apply
```

Or specify a custom cat name:

```bash
terraform apply -var="cat_name=Whiskers"
```

### View Outputs

Display the output values:

```bash
terraform output
```

Example output:
```
cat_file_content = "Whiskers"
cat_file_path = "./cat.txt"
```

### Verify the File

Check that the file was created:

```bash
cat cat.txt
```

### Clean Up

Remove the created resources:

```bash
terraform destroy
```

## Key Concepts Demonstrated

1. **Resource Block** - Defining infrastructure components
2. **Variables** - Making configurations flexible and reusable
3. **Outputs** - Exposing useful information after apply
4. **Provider Requirements** - Version constraints for reproducibility
5. **Terraform State** - Tracks managed resources (see `terraform.tfstate`)

## Next Steps

After mastering this example, you can:
- Add more variables (file permissions, multiple files)
- Create multiple resources
- Use variable validation
- Explore conditional expressions
- Move on to cloud provider resources (AWS, Azure, GCP)

## Learn More

- [Local Provider Documentation](https://registry.terraform.io/providers/hashicorp/local/latest/docs)
- [Terraform Language Documentation](https://www.terraform.io/language)
