# Development Environment
# Lower specs, single AZ, no Multi-AZ for cost savings

project_name = "myapp"
environment  = "dev"
aws_region   = "us-east-1"

# VPC Settings
vpc_cidr              = "10.0.0.0/16"
availability_zones    = ["us-east-1a", "us-east-1b"]
public_subnet_cidrs   = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnet_cidrs  = ["10.0.10.0/24", "10.0.20.0/24"]
database_subnet_cidrs = ["10.0.100.0/24", "10.0.101.0/24"]

# ECS Settings
container_image   = "nginx:latest"
container_port    = 80
container_cpu     = 256
container_memory  = 512
ecs_desired_count = 1
ecs_min_capacity  = 1
ecs_max_capacity  = 2

# RDS Settings
db_instance_class          = "db.t3.micro"
db_name                    = "appdb"
db_username                = "admin"
db_allocated_storage       = 20
db_max_allocated_storage   = 50
db_multi_az                = false
db_backup_retention_period = 7

# Monitoring
alarm_email                = ""  # Add your email for alerts
enable_enhanced_monitoring = false
