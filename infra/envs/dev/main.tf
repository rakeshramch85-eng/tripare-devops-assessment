module "network" {
  source = "../../modules/network"

  project_name      = var.project_name
  environment       = var.environment

  vpc_cidr          = var.vpc_cidr
  public_subnets    = var.public_subnets
  private_subnets   = var.private_subnets
  availability_zones = var.availability_zones
}

module "alb" {
  source = "../../modules/alb"

  project_name      = var.project_name
  environment       = var.environment

  vpc_id            = module.network.vpc_id
  public_subnet_ids = module.network.public_subnet_ids
}

module "ecs" {
  source = "../../modules/ecs"

  project_name = var.project_name
  environment  = var.environment
  aws_region   = var.aws_region

  vpc_id                = module.network.vpc_id
  private_subnet_ids    = module.network.private_subnet_ids

  alb_security_group_id = module.alb.alb_security_group_id
  target_group_arn      = module.alb.target_group_arn
}

module "rds" {
  source = "../../modules/rds"

  project_name = var.project_name
  environment  = var.environment

  vpc_id              = module.network.vpc_id
  private_subnet_ids  = module.network.private_subnet_ids

  ecs_security_group_id = module.ecs.ecs_security_group_id

  db_name                  = var.db_name
  db_username              = var.db_username
  db_password              = var.db_password
  db_instance_class        = var.db_instance_class
  backup_retention_period  = var.backup_retention_period
  deletion_protection      = var.deletion_protection
}