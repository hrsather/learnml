module "linear_regression_step_function" {
  source                 = "./linear_regression"
  step_function_role_arn = var.step_function_role_arn
  data_api_lambda_arn    = var.data_api_lambda_arn
  inference_lambda_arn   = var.inference_lambda_arn
}