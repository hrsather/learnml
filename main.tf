provider "aws" {
  region  = var.region
  profile = var.profile
}

terraform {
  backend "s3" {
    bucket         = "learnml-terraform"
    key            = "statefile.tfstate"
    encrypt        = true             # Enable server-side encryption for the state file
    dynamodb_table = "terraform-lock" # The DynamoDB table for state locking
  }
}

resource "aws_ecr_repository" "images" {
  name = "images"
  lifecycle {
    prevent_destroy = true
  }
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

module "linear_regression_step_function" {
  source                 = "./step_functions/linear_regression/"
  step_function_role_arn = module.roles.step_function_role_arn
  data_api_lambda_arn    = module.data_apis.data_api_lambda_arn
  inference_lambda_arn   = module.inference.linear_regression_lambda_arn
}


module "logistic_regression_step_function" {
  source                 = "./step_functions/logistic_regression/"
  step_function_role_arn = module.roles.step_function_role_arn
  data_api_lambda_arn    = module.data_apis.data_api_lambda_arn
  inference_lambda_arn   = module.inference.logistic_regression_lambda_arn
}

