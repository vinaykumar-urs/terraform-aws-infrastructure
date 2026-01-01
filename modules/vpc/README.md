# VPC Module

Creates a production-ready VPC with multi-AZ public and private subnets.

## Resources Created

- VPC with DNS support
- Internet Gateway
- NAT Gateway (one per AZ for high availability)
- Public subnets (for ALB, NAT Gateway)
- Private subnets (for ECS tasks)
- Database subnets (for RDS)
- Route tables with appropriate routes

## Usage

```hcl
module "vpc" {
  source = "./modules/vpc"

  project_name          = "myapp"
  environment           = "prod"
  vpc_cidr              = "10.0.0.0/16"
  availability_zones    = ["us-east-1a", "us-east-1b"]
  public_subnet_cidrs   = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs  = ["10.0.10.0/24", "10.0.20.0/24"]
  database_subnet_cidrs = ["10.0.100.0/24", "10.0.101.0/24"]
}
```
