# AWS Production Infrastructure with Terraform

[![Terraform](https://img.shields.io/badge/Terraform-v1.5+-purple.svg)](https://www.terraform.io/)
[![AWS](https://img.shields.io/badge/AWS-Production%20Ready-orange.svg)](https://aws.amazon.com/)
[![License](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

Production-grade AWS infrastructure using Terraform featuring VPC networking, ECS Fargate containers, RDS PostgreSQL, and comprehensive monitoring.

## 🏗️ Architecture

```
┌─────────────────────────────────────────────────────────────────────────┐
│                              AWS Cloud                                   │
│  ┌───────────────────────────────────────────────────────────────────┐  │
│  │                         VPC (10.0.0.0/16)                          │  │
│  │                                                                     │  │
│  │   ┌─────────────────┐              ┌─────────────────┐             │  │
│  │   │  Public Subnet  │              │  Public Subnet  │             │  │
│  │   │   10.0.1.0/24   │              │   10.0.2.0/24   │             │  │
│  │   │   ┌─────────┐   │              │   ┌─────────┐   │             │  │
│  │   │   │   ALB   │   │              │   │   NAT   │   │             │  │
│  │   │   └────┬────┘   │              │   └────┬────┘   │             │  │
│  │   └────────┼────────┘              └────────┼────────┘             │  │
│  │            │                                │                       │  │
│  │   ┌────────┼────────┐              ┌────────┼────────┐             │  │
│  │   │ Private Subnet  │              │ Private Subnet  │             │  │
│  │   │  10.0.10.0/24   │              │  10.0.20.0/24   │             │  │
│  │   │  ┌───────────┐  │              │  ┌───────────┐  │             │  │
│  │   │  │ECS Fargate│  │◄────────────►│  │ECS Fargate│  │             │  │
│  │   │  └───────────┘  │              │  └───────────┘  │             │  │
│  │   └─────────────────┘              └─────────────────┘             │  │
│  │                                                                     │  │
│  │   ┌─────────────────────────────────────────────────────────────┐  │  │
│  │   │                    Database Subnet                           │  │  │
│  │   │   ┌─────────────┐                    ┌─────────────┐        │  │  │
│  │   │   │ RDS Primary │◄──────────────────►│ RDS Standby │        │  │  │
│  │   │   │ (Multi-AZ)  │                    │  (Standby)  │        │  │  │
│  │   │   └─────────────┘                    └─────────────┘        │  │  │
│  │   └─────────────────────────────────────────────────────────────┘  │  │
│  └───────────────────────────────────────────────────────────────────┘  │
│                                                                          │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐                   │
│  │  CloudWatch  │  │     SNS      │  │   Secrets    │                   │
│  │   Alarms     │  │   Alerts     │  │   Manager    │                   │
│  └──────────────┘  └──────────────┘  └──────────────┘                   │
└─────────────────────────────────────────────────────────────────────────┘
```

## ✨ Features

- **🌐 Networking**: Multi-AZ VPC with public/private subnets, NAT Gateway, Internet Gateway
- **🐳 Containers**: ECS Fargate with auto-scaling, load balancer, and health checks
- **🗄️ Database**: RDS PostgreSQL with Multi-AZ, encryption, automated backups
- **📊 Monitoring**: CloudWatch dashboards, alarms, and SNS notifications
- **🔐 Security**: Security groups, IAM roles, Secrets Manager integration
- **📦 Modular**: Reusable Terraform modules for each component

## 📁 Project Structure

```
.
├── main.tf                 # Root module - ties everything together
├── variables.tf            # Input variables
├── outputs.tf              # Output values
├── versions.tf             # Provider and Terraform versions
├── modules/
│   ├── vpc/                # VPC, subnets, gateways, route tables
│   ├── ecs/                # ECS cluster, service, task definition, ALB
│   ├── rds/                # RDS PostgreSQL instance
│   └── monitoring/         # CloudWatch dashboards and alarms
└── environments/
    ├── dev.tfvars          # Development environment values
    └── prod.tfvars         # Production environment values
```

## 🚀 Quick Start

### Prerequisites

- [Terraform](https://www.terraform.io/downloads.html) >= 1.5.0
- [AWS CLI](https://aws.amazon.com/cli/) configured with appropriate credentials
- AWS account with permissions for VPC, ECS, RDS, CloudWatch

### Deploy

```bash
# Clone the repository
git clone https://github.com/vinaykumar-urs/terraform-aws-infrastructure.git
cd terraform-aws-infrastructure

# Initialize Terraform
terraform init

# Review the plan (development environment)
terraform plan -var-file=environments/dev.tfvars

# Apply the configuration
terraform apply -var-file=environments/dev.tfvars

# For production
terraform apply -var-file=environments/prod.tfvars
```

### Destroy

```bash
terraform destroy -var-file=environments/dev.tfvars
```

## ⚙️ Configuration

### Input Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `project_name` | Name of the project | `"myapp"` |
| `environment` | Environment (dev/staging/prod) | `"dev"` |
| `aws_region` | AWS region | `"us-east-1"` |
| `vpc_cidr` | VPC CIDR block | `"10.0.0.0/16"` |
| `container_image` | Docker image for ECS | - |
| `container_port` | Container port | `80` |
| `db_instance_class` | RDS instance type | `"db.t3.micro"` |

### Outputs

| Output | Description |
|--------|-------------|
| `vpc_id` | VPC ID |
| `alb_dns_name` | Application Load Balancer DNS name |
| `ecs_cluster_name` | ECS cluster name |
| `rds_endpoint` | RDS database endpoint |

## 💰 Cost Estimation

| Environment | Monthly Cost (approx) |
|-------------|----------------------|
| Development | $50-100 |
| Production | $200-400 |

*Costs vary based on usage. Use AWS Cost Calculator for accurate estimates.*

## 🔧 Customization

### Adding a New Service

1. Create a new module in `modules/`
2. Add module call in `main.tf`
3. Define variables and outputs
4. Update documentation

### Scaling

Modify `ecs_desired_count` and auto-scaling policies in the ECS module.

## 📝 License

MIT License - feel free to use this for your projects!

## 👤 Author

**Vinay Kumar**
- GitHub: [@vinaykumar-urs](https://github.com/vinaykumar-urs)
- AWS Certified Solutions Architect Associate
- 3+ Years SRE/DevOps Experience

---

⭐ **If you find this helpful, please star the repository!**
