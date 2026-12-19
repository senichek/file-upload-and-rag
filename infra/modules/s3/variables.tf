
variable "bucket_name" {
  description = "Name of S3 bucket"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "versioning_enabled" {
  description = "Enable S3 bucket versioning."
  type        = bool
  default     = true
}

variable "force_destroy" {
  description = "Allow Terraform to delete a non-empty bucket."
  type        = bool
  default     = false
}

variable "transition_days" {
  description = "Number of days before transitioning current objects to an archival storage class."
  type        = number
  default     = null

  validation {
    condition = (
      var.transition_days == null ||
      var.transition_days >= 1
    )
    error_message = "Transition days must be at least 1."
  }
}

variable "transition_storage_class" {
  description = "Target S3 storage class."
  type        = string
  default     = "GLACIER"

  validation {
    condition = contains([
      "ONEZONE_IA",
      "GLACIER_IR"
    ], var.transition_storage_class)

    error_message = "Unsupported S3 storage class."
  }
}

variable "cors_rules" {
  description = "CORS rules for the S3 bucket"
  type = list(object({
    allowed_methods = list(string)
    allowed_origins = list(string)
    allowed_headers = optional(list(string), ["*"])
    expose_headers  = optional(list(string), [])
    max_age_seconds = optional(number, 3000)
  }))
  default = []
}

variable "tags" {
  description = "Additional resource tags"
  type        = map(string)
  default     = {}
}

