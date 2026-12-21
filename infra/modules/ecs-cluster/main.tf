
locals {
  resource_name = "${var.cluster_name}-${var.environment}"
  tags = var.tags
}


resource "aws_ecs_cluster" "this" {
  name = "${local.resource_name}"
  tags = "${local.tags}"
}

