
include "root" {
  path = find_in_parent_folders("root.hcl")
}

locals {
  env_config = read_terragrunt_config(
    find_in_parent_folders("env.hcl")
  )

  region_config = read_terragrunt_config(
    find_in_parent_folders("region.hcl")
  )
}

terraform {
  source = "../../../../modules/vpc"
}

inputs = {
  name                       = local.env_config.locals.name
  environment                = local.env_config.locals.environment
  vpc_cidr                   = local.env_config.locals.vpc_cidr

  availability_zones = (
    local.region_config.locals.availability_zones
  )

  public_subnet_cidrs = (
    local.env_config.locals.public_subnet_cidrs
  )

  private_app_subnet_cidrs = (
    local.env_config.locals.private_app_subnet_cidrs
  )

  private_db_subnet_cidrs = (
    local.env_config.locals.private_db_subnet_cidrs
  )

  nat_gateway_mode = (
    local.env_config.locals.nat_gateway_mode
  )

  enable_s3_gateway_endpoint = (
    local.env_config.locals.enable_s3_gateway_endpoint
  )

  tags = {
    Environment = local.env_config.locals.environment
  }
}
