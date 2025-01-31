resource "aws_lambda_function" "lambda_build" {
  function_name = var.function_name
  role          = var.lambda_role_arn
  package_type  = "Image"
  image_uri     = "${var.ecr_url}@${data.aws_ecr_image.image.image_digest}"

  timeout     = 900  # 15 mins
  memory_size = 3008 # Mb
  depends_on = [data.aws_ecr_image.image]
  image_config {
    command = ["lambda_function.lambda_handler"]
  }
}

data "aws_ecr_image" "image" {
  repository_name = "images" 
  image_tag = var.function_name
  depends_on  = [module.docker_push_build]
}


module "docker_push_build" {
  source      = "../docker_push_build"
  region      = var.region
  image_name  = var.function_name
  context_dir = "${var.source_path}/code"
  profile     = var.profile
  ecr_url     = var.ecr_url

  triggers = {
    dockerfile = file("${var.source_path}/code/Dockerfile")
    context    = filemd5("${var.source_path}/code/lambda_function.py")
  }
}
