
locals {
  resource_name = "${var.role_name}-${var.environment}"
  tags = var.tags

  trust_statements = [
    for relationship in var.trust_relationships : merge(
      {
        Sid    = relationship.name
        Effect = relationship.effect

        Principal = {
          for principal in relationship.principals :
          principal.type => principal.identifiers
        }

        Action = relationship.actions
      },
      length(relationship.conditions) > 0 ? {
        Condition = {
          for condition in relationship.conditions :
          condition.test => {
            (condition.variable) = condition.values
          }
        }
      } : {}
    )
  ]

  trust_policy = {
    Version   = "2012-10-17"
    Statement = local.trust_statements
  }
}

resource "aws_iam_role" "this" {
  name                 = local.resource_name
  description          = var.role_description
  assume_role_policy   = jsonencode(local.trust_policy)
  max_session_duration = var.max_session_duration

  tags = local.tags
}

resource "aws_iam_policy" "this" {
  for_each = {
    for permission in var.permissions :
    permission.name => permission
  }

  name        = each.value.name
  description = each.value.description

  policy = jsonencode(each.value.policy)

  tags = local.tags
}

resource "aws_iam_role_policy_attachment" "this" {
  for_each = aws_iam_policy.this

  role       = aws_iam_role.this.name
  policy_arn = each.value.arn
}

resource "aws_iam_role_policy_attachment" "managed" {
  for_each = toset(var.managed_policy_arns)

  role       = aws_iam_role.this.name
  policy_arn = each.value
}

