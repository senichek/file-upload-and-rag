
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
  role_name        = "${local.env_config.locals.name}-ECS-Execution"
  role_description = "IAM execution role for ECS Fargate tasks"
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
      name        = "EcrAccess"
      description = "Allow ECS Fargate to pull images from ECR"

      policy = {
        Version = "2012-10-17"

        Statement = [
          {
            Sid    = "ECRAuthorization"
            Effect = "Allow"

            Action = [
              "ecr:GetAuthorizationToken"
            ]

            Resource = ["*"]
          },
          {
            Sid    = "ECRImagePull"
            Effect = "Allow"

            Action = [
              "ecr:BatchCheckLayerAvailability",
              "ecr:GetDownloadUrlForLayer",
              "ecr:BatchGetImage"
            ]

            Resource = [
              "arn:aws:ecr:${local.env_config.locals.aws_region}:${local.env_config.locals.aws_account_id}:repository/${local.env_config.locals.name}-${local.env_config.locals.environment}"
            ]
          }
        ]
      }
    },
    {
      name        = "CloudWatchLogs"
      description = "Allow ECS Fargate to publish container logs"

      policy = {
        Version = "2012-10-17"

        Statement = [
          {
            Sid    = "CloudWatchLogsAccess"
            Effect = "Allow"

            Action = [
              "logs:CreateLogStream",
              "logs:PutLogEvents"
            ]

            Resource = [
              "arn:aws:logs:${local.env_config.locals.aws_region}:${local.env_config.locals.aws_account_id}:log-group:/application/*:log-stream:*"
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
