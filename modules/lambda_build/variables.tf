variable "function_name" {
  description = "The name of the function"
  type        = string
}

variable "region" {
  description = "The AWS region to deploy resources"
  type        = string
}

variable "profile" {
  description = "The profile to assume"
  type        = string
  default     = "personal"
}

variable "ecr_url" {
  description = "The url of our ECR"
  type        = string
}

variable "source_path" {
  description = "The source path of the calling module"
  type        = string
}

variable "lambda_role_arn" {
  description = "The url of our lambda role"
  type        = string
}
