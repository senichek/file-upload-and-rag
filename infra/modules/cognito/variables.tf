
variable "name" {
  description = "Name prefix for resources"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "callback_urls" {
  description = "Allowed OAuth callback URLs."
  type        = list(string)
  default     = []
}

variable "logout_urls" {
  description = "Allowed OAuth logout URLs."
  type        = list(string)
  default     = []
}

variable "enable_oauth" {
  description = "Enable Cognito OAuth authorization code flow."
  type        = bool
  default     = false
}

variable "domain_prefix" {
  description = "Optional Cognito hosted UI domain prefix."
  type        = string
  default     = null
}

variable "deletion_protection" {
  description = "Enable Cognito user pool deletion protection."
  type        = bool
  default     = false
}

variable "minimum_password_length" {
  description = "Minimum password length."
  type        = number
  default     = 12

  validation {
    condition     = var.minimum_password_length >= 8 && var.minimum_password_length <= 99
    error_message = "Password length must be between 8 and 99."
  }
}

variable "require_lowercase" {
  type    = bool
  default = true
}

variable "require_uppercase" {
  type    = bool
  default = true
}

variable "require_numbers" {
  type    = bool
  default = true
}

variable "require_symbols" {
  type    = bool
  default = true
}

variable "tags" {
  description = "Additional resource tags"
  type        = map(string)
  default     = {}
}
