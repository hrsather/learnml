variable "step_function_role_arn" {
  description = "The arn of the step function execution role"
  type        = string
}

variable "data_api_lambda_arn" {
  description = "The arn of the data api lambda"
  type        = string
}

variable "inference_lambda_arn" {
  description = "The arn of the inference lambda"
  type        = string
}