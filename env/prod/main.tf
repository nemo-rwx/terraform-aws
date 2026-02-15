terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
}

module "network" {
  source   = "../../modules/network"
  env      = var.env
  vpc_cidr = var.vpc_cidr
  azs      = var.azs
}

module "security" {
  source = "../../modules/security"
  env    = var.env
  vpc_id = module.network.vpc_id
}

module "ecr" {
  source = "../../modules/ecr"
  env    = var.env
}

module "rds" {
  source = "../../modules/rds"

  env                    = var.env
  vpc_id                 = module.network.vpc_id
  private_db_subnets     = module.network.private_db_subnets
  app_security_group_id  = module.security.app_sg_id

  db_username = var.db_username
  db_password = var.db_password
}

module "eks" {
  source = "../../modules/eks"

  env                 = var.env
  private_app_subnets = module.network.private_app_subnets
}
