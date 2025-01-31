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

variable "lambda_role_arn" {
  description = "The url of our lambda role"
  type        = string
}