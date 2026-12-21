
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
  source = "../../../../modules/cognito"
}

inputs = {
  name                       = local.env_config.locals.name
  environment                = local.env_config.locals.environment

  tags = {
    Environment = local.env_config.locals.environment
  }

  deletion_protection = false

  minimum_password_length = 12

  require_lowercase = true
  require_uppercase = true
  require_numbers   = true
  require_symbols   = true

  # Direct Cognito authentication from React.
  enable_oauth = false
}
