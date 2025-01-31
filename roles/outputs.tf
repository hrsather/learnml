output "lambda_role_arn" {
  value = module.lambda_role.lambda_role_arn
}

output "step_function_role_arn" {
  value = module.step_function_role.step_function_role_arn
}