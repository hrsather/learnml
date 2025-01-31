module "data_apis" {
  source          = "./linear"
  region          = var.region
  ecr_url         = var.ecr_url
  profile         = var.profile
  lambda_role_arn = var.lambda_role_arn
}