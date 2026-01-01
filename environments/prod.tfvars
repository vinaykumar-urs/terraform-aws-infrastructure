# Production Environment
# High availability, Multi-AZ, enhanced monitoring

project_name = "myapp"
environment  = "prod"
aws_region   = "us-east-1"

# VPC Settings
vpc_cidr              = "10.0.0.0/16"
availability_zones    = ["us-east-1a", "us-east-1b", "us-east-1c"]
public_subnet_cidrs   = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
private_subnet_cidrs  = ["10.0.10.0/24", "10.0.20.0/24", "10.0.30.0/24"]
database_subnet_cidrs = ["10.0.100.0/24", "10.0.101.0/24", "10.0.102.0/24"]

# ECS Settings
container_image   = "your-ecr-repo/app:latest"
container_port    = 80
container_cpu     = 512
container_memory  = 1024
ecs_desired_count = 2
ecs_min_capacity  = 2
ecs_max_capacity  = 10

# RDS Settings
db_instance_class          = "db.t3.medium"
db_name                    = "appdb"
db_username                = "admin"
db_allocated_storage       = 50
db_max_allocated_storage   = 200
db_multi_az                = true
db_backup_retention_period = 30

# Monitoring
alarm_email                = "ops@yourcompany.com"
enable_enhanced_monitoring = true
