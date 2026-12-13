# Terraform EC2 Instance Demo

A small Terraform exercise that provisions an Amazon EC2 instance and a security group in the AWS region configured by the provider.

## Resources

- AWS provider
- One EC2 instance
- Security group allowing SSH only from a configured administrator CIDR

The default instance type is `t2.micro`. The AMI ID and key pair name are currently supplied through Terraform variables in `variable.tf`; verify that the AMI is valid in the selected region and that the key pair exists in the target account.

## Prerequisites

- Terraform CLI
- AWS CLI
- AWS credentials configured through a supported credential provider
- An existing EC2 key pair in the selected AWS region

## Configure access safely

The SSH ingress rule requires `ssh_cidr`. Copy the example file and replace the TEST-NET value with your trusted public IPv4 address in CIDR notation, normally `your.ip.address/32`.

```bash
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars and set ssh_cidr to your trusted public IP /32.
```

Do not set SSH access to `0.0.0.0/0`.

## Initialize and review

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
```

Review the plan and verify the AWS account and region before provisioning:

```bash
terraform apply
```

## Cleanup

EC2 resources may incur charges. When finished, verify the workspace and remove the resources created by this configuration:

```bash
terraform destroy
```

## Files

```text
.
├── main.tf
├── provider.tf
├── variable.tf
├── output.tf
├── terraform.tfvars.example
└── .gitignore
```

Terraform state files and populated local variable files are ignored by Git. Keep state encrypted and access-controlled; do not commit state or credentials.
