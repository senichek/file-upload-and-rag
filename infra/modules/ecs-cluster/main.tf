
locals {
  common_tags = merge(var.tags, {
    Environment = var.environment
    ManagedBy   = "Terraform"
  })

  resource_name = "${var.cluster_name}-${var.environment}"
}


resource "aws_ecs_cluster" "this" {
  name = "${local.resource_name}"
}

