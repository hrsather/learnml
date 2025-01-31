resource "null_resource" "docker_build_push" {
  triggers = {
    ecr_url        = var.ecr_url
    image_name     = var.image_name
    context_dir    = var.context_dir
    region         = var.region
    profile        = var.profile
    command_hash   = sha256(file("${path.module}/docker_build.sh"))  # Hash of the file content
  }

  provisioner "local-exec" {
    command = "bash ${path.module}/docker_build.sh ${var.region} ${var.profile} ${var.ecr_url} ${var.image_name} ${var.context_dir}"

    environment = {
      AWS_DEFAULT_REGION = var.region
    }
  }
}

