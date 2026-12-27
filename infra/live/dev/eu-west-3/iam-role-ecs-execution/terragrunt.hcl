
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
  role_name         = "${local.env_config.locals.name}-ECS-Execution"
  role_description  = "IAM role for ECS"
  environment       = local.env_config.locals.environment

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
      description = "Allow access to application S3 bucket"

      policy = {
        Version = "2012-10-17"

        Statement = [
          {
            Effect = "Allow"

            Action = [
              "s3:GetObject",
              "s3:PutObject",
              "s3:ListBucket"
            ]

            Resource = [
              "arn:aws:s3:::my-application-bucket",
              "arn:aws:s3:::my-application-bucket/*"
            ]
          }
        ]
      }
    },
    {
      name        = "CloudWatchAccess"
      description = "Allow writing application logs"

      policy = {
        Version = "2012-10-17"

        Statement = [
          {
            Effect = "Allow"

            Action = [
              "logs:CreateLogStream",
              "logs:PutLogEvents"
            ]

            Resource = [
              "arn:aws:logs:*:*:log-group:/application/*"
            ]
          }
        ]
      }
    }
  ]

  tags = {
    Environment = local.env_config.locals.environment
  }
}
