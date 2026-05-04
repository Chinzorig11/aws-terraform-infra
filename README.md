# AWS Infrastructure with Terraform

Production-ready AWS infrastructure provisioned with Terraform. Deploys a complete web application stack including VPC, EC2, RDS, S3, and CloudWatch monitoring.

## Architecture

```
┌─────────────────────────────────────────────────────┐
│                    AWS Cloud                         │
│  ┌──────────────────────────────────────────────┐   │
│  │              VPC (10.0.0.0/16)                │   │
│  │  ┌─────────────┐    ┌─────────────┐          │   │
│  │  │ Public Sub  │    │ Public Sub  │          │   │
│  │  │ 10.0.1.0/24 │    │ 10.0.2.0/24 │          │   │
│  │  │   ┌─────┐   │    │   ┌─────┐   │          │   │
│  │  │   │ EC2 │   │    │   │ EC2 │   │          │   │
│  │  │   └─────┘   │    │   └─────┘   │          │   │
│  │  └──────┬──────┘    └──────┬──────┘          │   │
│  │         │    ┌─────────┐   │                  │   │
│  │         └────┤   ALB   ├───┘                  │   │
│  │              └─────────┘                      │   │
│  │  ┌─────────────┐    ┌─────────────┐          │   │
│  │  │ Private Sub │    │ Private Sub │          │   │
│  │  │ 10.0.3.0/24 │    │ 10.0.4.0/24 │          │   │
│  │  │   ┌─────┐   │    │   ┌─────┐   │          │   │
│  │  │   │ RDS │   │    │   │(Rep)│   │          │   │
│  │  │   └─────┘   │    │   └─────┘   │          │   │
│  │  └─────────────┘    └─────────────┘          │   │
│  └──────────────────────────────────────────────┘   │
│  ┌──────────┐  ┌──────────────┐  ┌──────────────┐  │
│  │    S3    │  │  CloudWatch  │  │     IAM      │  │
│  │ (Logs)  │  │  (Monitoring)│  │  (Policies)  │  │
│  └──────────┘  └──────────────┘  └──────────────┘  │
└─────────────────────────────────────────────────────┘
```

## Features

- **VPC** with public/private subnets across 2 AZs
- **EC2** instances with Auto Scaling Group
- **RDS** PostgreSQL with Multi-AZ standby
- **ALB** (Application Load Balancer) with health checks
- **S3** bucket for application logs
- **CloudWatch** alarms for CPU, memory, and disk monitoring
- **IAM** roles with least-privilege access
- **Security Groups** with strict ingress/egress rules

## Prerequisites

- [Terraform](https://www.terraform.io/downloads) >= 1.5
- [AWS CLI](https://aws.amazon.com/cli/) configured
- AWS account with appropriate permissions

## Quick Start

```bash
# Clone repository
git clone https://github.com/chinzorig11/aws-terraform-infra.git
cd aws-terraform-infra

# Initialize Terraform
terraform init

# Review the plan
terraform plan -var-file="environments/dev.tfvars"

# Apply infrastructure
terraform apply -var-file="environments/dev.tfvars"

# Destroy when done
terraform destroy -var-file="environments/dev.tfvars"
```

## Project Structure

```
.
├── main.tf                 # Provider and backend configuration
├── variables.tf            # Input variables
├── outputs.tf              # Output values
├── vpc.tf                  # VPC, subnets, route tables
├── ec2.tf                  # EC2 instances, ASG, launch template
├── rds.tf                  # RDS PostgreSQL instance
├── alb.tf                  # Application Load Balancer
├── s3.tf                   # S3 bucket for logs
├── cloudwatch.tf           # CloudWatch alarms and dashboards
├── iam.tf                  # IAM roles and policies
├── security_groups.tf      # Security group rules
├── environments/
│   ├── dev.tfvars          # Development variables
│   └── prod.tfvars         # Production variables
└── README.md
```

## Monitoring

CloudWatch alarms are configured for:
- EC2 CPU utilization > 80%
- RDS free storage < 5GB
- ALB 5xx error rate > 5%
- ALB target response time > 3s

## Security

- All RDS instances in private subnets (no public access)
- EC2 instances accessible only through ALB
- IAM roles follow least-privilege principle
- S3 bucket encryption enabled (AES-256)
- Security groups restrict traffic to necessary ports only

## Author

**Chinzorig Ochirbat** — [GitHub](https://github.com/chinzorig11) | [LinkedIn](https://linkedin.com/in/chinzorig-o-53578021b)
