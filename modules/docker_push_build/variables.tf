variable "region" {
  description = "The AWS region to deploy resources"
  type        = string
}

variable "profile" {
  description = "The AWS region to deploy resources"
  type        = string
}

variable "image_name" {
  description = "The name of the Docker image to build and push"
  type        = string
}

variable "ecr_url" {
  description = "The url of our ECR"
  type        = string
}

variable "context_dir" {
  description = "The directory containing the Dockerfile and the code to be packaged"
  type        = string
}

variable "triggers" {
  description = "Triggers to rebuild"
  type        = map(any)
}