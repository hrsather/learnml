module "lambda_role" {
  source = "./lambda"
}

module "step_function_role" {
  source = "./step_function"
}