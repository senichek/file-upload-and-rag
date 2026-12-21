
include "root" {
  path = find_in_parent_folders("root.hcl")
}

locals {
  env_config = read_terragrunt_config(
    find_in_parent_folders("env.hcl")
  )
}

terraform {
  source = "../../../../modules/ecs-cluster"
}

inputs = {
  cluster_name = local.env_config.locals.name
  environment = local.env_config.locals.environment
  
  tags = {
    Environment = local.env_config.locals.environment
  }
}
