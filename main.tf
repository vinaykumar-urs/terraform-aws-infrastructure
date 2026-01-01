# ---------------------------------------------------------------------------------------------------------------------
# AWS PRODUCTION INFRASTRUCTURE
# This is the root module that brings together all the infrastructure components
# ---------------------------------------------------------------------------------------------------------------------

locals {
  name_prefix = "${var.project_name}-${var.environment}"
}

# ---------------------------------------------------------------------------------------------------------------------
# VPC MODULE
# Creates VPC with public/private subnets, NAT Gateway, Internet Gateway
# ---------------------------------------------------------------------------------------------------------------------

module "vpc" {
  source = "./modules/vpc"

  project_name          = var.project_name
  environment           = var.environment
  vpc_cidr              = var.vpc_cidr
  availability_zones    = var.availability_zones
  public_subnet_cidrs   = var.public_subnet_cidrs
  private_subnet_cidrs  = var.private_subnet_cidrs
  database_subnet_cidrs = var.database_subnet_cidrs
}

# ---------------------------------------------------------------------------------------------------------------------
# ECS MODULE
# Creates ECS Fargate cluster, service, task definition, and ALB
# ---------------------------------------------------------------------------------------------------------------------

module "ecs" {
  source = "./modules/ecs"

  project_name       = var.project_name
  environment        = var.environment
  vpc_id             = module.vpc.vpc_id
  public_subnet_ids  = module.vpc.public_subnet_ids
  private_subnet_ids = module.vpc.private_subnet_ids
  
  container_image   = var.container_image
  container_port    = var.container_port
  container_cpu     = var.container_cpu
  container_memory  = var.container_memory
  
  desired_count = var.ecs_desired_count
  min_capacity  = var.ecs_min_capacity
  max_capacity  = var.ecs_max_capacity
  
  db_endpoint   = module.rds.endpoint
  db_secret_arn = module.rds.secret_arn
}

# ---------------------------------------------------------------------------------------------------------------------
# RDS MODULE
# Creates PostgreSQL RDS instance with encryption and backups
# ---------------------------------------------------------------------------------------------------------------------

module "rds" {
  source = "./modules/rds"

  project_name     = var.project_name
  environment      = var.environment
  vpc_id           = module.vpc.vpc_id
  subnet_ids       = module.vpc.database_subnet_ids
  
  instance_class         = var.db_instance_class
  database_name          = var.db_name
  master_username        = var.db_username
  allocated_storage      = var.db_allocated_storage
  max_allocated_storage  = var.db_max_allocated_storage
  multi_az               = var.db_multi_az
  backup_retention_period = var.db_backup_retention_period
  
  allowed_security_groups = [module.ecs.ecs_security_group_id]
  
  enable_enhanced_monitoring = var.enable_enhanced_monitoring
}

# ---------------------------------------------------------------------------------------------------------------------
# MONITORING MODULE
# Creates CloudWatch dashboards, alarms, and SNS notifications
# ---------------------------------------------------------------------------------------------------------------------

module "monitoring" {
  source = "./modules/monitoring"

  project_name = var.project_name
  environment  = var.environment
  aws_region   = var.aws_region
  
  ecs_cluster_name = module.ecs.cluster_name
  ecs_service_name = module.ecs.service_name
  alb_arn_suffix   = module.ecs.alb_arn_suffix
  rds_identifier   = module.rds.identifier
  
  alarm_email = var.alarm_email
}
