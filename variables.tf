variable "region" {
  description = "The AWS region to deploy resources"
  default     = "us-east-1"
  type        = string
}

variable "profile" {
  description = "The profile to assume"
  default     = "personal"
  type        = string
}
