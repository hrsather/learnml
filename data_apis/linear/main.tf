locals {
  function_name = "data_api_linear"
}

module "lambda_build" {
  source          = "../../modules/lambda_build"
  function_name   = local.function_name
  ecr_url         = var.ecr_url
  region          = var.region
  source_path     = path.module
  lambda_role_arn = var.lambda_role_arn
}
