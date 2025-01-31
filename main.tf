provider "aws" {
  region  = var.region
  profile = var.profile
}

resource "aws_ecr_repository" "images" {
  name = "images"
}

module "roles" {
  source = "./roles"
}

module "data_apis" {
  source          = "./data_apis"
  region          = var.region
  ecr_url         = aws_ecr_repository.images.repository_url
  profile         = var.profile
  lambda_role_arn = module.roles.lambda_role_arn
}

module "inference" {
  source          = "./inference"
  region          = var.region
  ecr_url         = aws_ecr_repository.images.repository_url
  profile         = var.profile
  lambda_role_arn = module.roles.lambda_role_arn
}

module "step_functions" {
  source                 = "./step_functions"
  step_function_role_arn = module.roles.step_function_role_arn
  data_api_lambda_arn    = module.data_apis.data_api_lambda_arn
  inference_lambda_arn   = module.inference.linear_regression_lambda_arn
}



