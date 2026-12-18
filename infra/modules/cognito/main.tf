
locals {
  common_tags = merge(var.tags, {
    Environment = var.environment
    ManagedBy   = "Terraform"
  })

  resource_name = "${var.name}-${var.environment}"
}

# --------------------------------------------------
# Cognito User Pool
# --------------------------------------------------

resource "aws_cognito_user_pool" "this" {
  name = "${local.resource_name}-user-pool"

  deletion_protection = var.deletion_protection ? "ACTIVE" : "INACTIVE"

  # Email-based authentication
  username_attributes      = ["email"]
  auto_verified_attributes = ["email"]

  username_configuration {
    case_sensitive = false
  }

  # Password policy
  password_policy {
    minimum_length                   = var.minimum_password_length
    require_lowercase                = var.require_lowercase
    require_uppercase                = var.require_uppercase
    require_numbers                  = var.require_numbers
    require_symbols                  = var.require_symbols
    temporary_password_validity_days = 7
    password_history_size            = 5
  }

  # Account recovery
  account_recovery_setting {
    recovery_mechanism {
      name     = "verified_email"
      priority = 1
    }
  }

  # Email verification
  verification_message_template {
    default_email_option = "CONFIRM_WITH_CODE"
  }

  tags = merge(local.common_tags, {
    Name = "${local.resource_name}-user-pool"
  })
}

# --------------------------------------------------
# Cognito User Pool Client
# --------------------------------------------------

resource "aws_cognito_user_pool_client" "this" {
  name         = "${local.resource_name}-web-client"
  user_pool_id = aws_cognito_user_pool.this.id

  # Public client for React SPA
  generate_secret = false

  # Authentication flows
  explicit_auth_flows = [
    "ALLOW_USER_SRP_AUTH",
    "ALLOW_REFRESH_TOKEN_AUTH"
  ]

  prevent_user_existence_errors = "ENABLED"

  enable_token_revocation = true

  # Token validity
  access_token_validity  = 60
  id_token_validity      = 60
  refresh_token_validity = 30

  token_validity_units {
    access_token  = "minutes"
    id_token      = "minutes"
    refresh_token = "days"
  }

  # OAuth configuration
  allowed_oauth_flows_user_pool_client = var.enable_oauth

  allowed_oauth_flows = var.enable_oauth ? [
    "code"
  ] : []

  allowed_oauth_scopes = var.enable_oauth ? [
    "openid",
    "email",
    "profile"
  ] : []

  callback_urls = var.callback_urls
  logout_urls   = var.logout_urls

  supported_identity_providers = ["COGNITO"]
}

# --------------------------------------------------
# Cognito User Pool Domain (Optional)
# --------------------------------------------------

resource "aws_cognito_user_pool_domain" "this" {
  count = var.domain_prefix == null ? 0 : 1

  domain       = var.domain_prefix
  user_pool_id = aws_cognito_user_pool.this.id
}
