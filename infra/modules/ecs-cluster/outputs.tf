output "aws_ecs_cluster_arn" {
  description = "ECS Cluster ARN."
  value       = aws_ecs_cluster.this.arn
}