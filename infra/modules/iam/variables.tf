variable "role_name" {
  description = "Name of the IAM role"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "role_description" {
  description = "Description of the IAM role"
  type        = string
  default     = null
}

variable "permissions" {
  description = "List of IAM permissions policies"
  type = list(object({
    name        = string
    description = optional(string)
    policy      = any
  }))
  default = []
}

variable "trust_relationships" {
  description = "List of IAM trust relationships"
  type = list(object({
    name   = string
    effect = optional(string, "Allow")

    principals = list(object({
      type        = string
      identifiers = list(string)
    }))

    actions = optional(list(string), ["sts:AssumeRole"])

    conditions = optional(list(object({
      test     = string
      variable = string
      values   = list(string)
    })), [])
  }))
}

variable "managed_policy_arns" {
  description = "List of managed policy ARNs to attach"
  type        = list(string)
  default     = []
}

variable "max_session_duration" {
  description = "Maximum session duration in seconds"
  type        = number
  default     = 3600
}

variable "tags" {
  description = "Additional resource tags"
  type        = map(string)
  default     = {}
}


