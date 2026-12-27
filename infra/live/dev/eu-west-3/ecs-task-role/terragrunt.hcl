
include "root" {
  path = find_in_parent_folders("root.hcl")
}

locals {
  env_config = read_terragrunt_config(
    find_in_parent_folders("env.hcl")
  )
}

terraform {
  source = "../../../../modules/iam"
}

inputs = {
  role_name        = "${local.env_config.locals.name}-ECS-Task"
  role_description = "IAM task role for ECS Fargate application"
  environment      = local.env_config.locals.environment

  max_session_duration = 3600

  # Trust relationships
  trust_relationships = [
    {
      name = "ECSTaskTrust"

      principals = [
        {
          type = "Service"
          identifiers = [
            "ecs-tasks.amazonaws.com"
          ]
        }
      ]

      actions = [
        "sts:AssumeRole"
      ]

      conditions = []
    }
  ]

  # Permissions policies
  permissions = [
    {
      name        = "S3Access"
      description = "Allow application to upload, read and list S3 files"

      policy = {
        Version = "2012-10-17"

        Statement = [
          {
            Effect = "Allow"

            Action = [
              "s3:GetObject",
              "s3:PutObject"
            ]

            Resource = [
              "arn:aws:s3:::${local.env_config.locals.name}-${local.env_config.locals.environment}/*"
            ]
          },
          {
            Effect = "Allow"

            Action = [
              "s3:ListBucket"
            ]

            Resource = [
              "arn:aws:s3:::my-application-bucket"
            ]
          }
        ]
      }
    }
  ]

  managed_policy_arns = []

  tags = {
    Environment = local.env_config.locals.environment
  }
}
