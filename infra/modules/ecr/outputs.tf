output "ecr_arn" {
  description = "ECR repo ARN."
  value       = aws_ecr_repository.this.arn
}