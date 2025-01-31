resource "null_resource" "docker_build_push" {
  triggers = var.triggers

  provisioner "local-exec" {
    command = <<-EOT
      # Authenticate Docker with AWS ECR
      aws ecr get-login-password --region ${var.region} --profile ${var.profile} | docker login --username AWS --password-stdin ${var.ecr_url}

      # Build the Docker image
      docker build -t ${var.image_name} ${var.context_dir}

      # Tag the Docker image
      docker tag ${var.image_name} ${var.ecr_url}:${var.image_name}

      # Push the image to ECR
      docker push ${var.ecr_url}:${var.image_name}
    EOT

    environment = {
      AWS_DEFAULT_REGION = "us-east-1"
    }
  }
}
