
include "root" {
  path = find_in_parent_folders("root.hcl")
}

locals {
  env_config = read_terragrunt_config(
    find_in_parent_folders("env.hcl")
  )
}

terraform {
  source = "../../../../modules/s3"
}

inputs = {
  bucket_name = local.env_config.locals.name
  environment = local.env_config.locals.environment

  versioning_enabled = true

  transition_days           = 7
  transition_storage_class  = "GLACIER_IR"

  cors_rules = [
    {
      allowed_methods = ["GET", "HEAD"]
      allowed_origins = [
        "http://localhost:5173"
      ]
      allowed_headers = ["*"]
      expose_headers  = ["ETag"]
      max_age_seconds = 3000
    }
  ]

  tags = {
    Environment = local.env_config.locals.environment
  }
}
