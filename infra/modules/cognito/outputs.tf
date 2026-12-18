
output "user_pool_id" {
  description = "Cognito User Pool ID."
  value       = aws_cognito_user_pool.this.id
}

output "user_pool_arn" {
  description = "Cognito User Pool ARN."
  value       = aws_cognito_user_pool.this.arn
}

output "user_pool_endpoint" {
  description = "Cognito User Pool endpoint."
  value       = aws_cognito_user_pool.this.endpoint
}

output "user_pool_client_id" {
  description = "Cognito App Client ID."
  value       = aws_cognito_user_pool_client.this.id
}

output "user_pool_domain" {
  description = "Cognito hosted UI domain."
  value       = try(aws_cognito_user_pool_domain.this[0].cloudfront_distribution, null)
}
