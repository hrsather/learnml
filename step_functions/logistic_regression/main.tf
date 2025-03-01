resource "aws_sfn_state_machine" "logistic_state_machine" {
  name     = "logistic-state-machine"
  role_arn = var.step_function_role_arn

  definition = jsonencode({
    StartAt = "GetData",
    States = {
      GetData = {
        Type     = "Task"
        Resource = var.data_api_lambda_arn
        Next     = "Inference"
      },
      Inference = {
        Type     = "Task"
        Resource = var.inference_lambda_arn
        End      = true
      }
    }
  })
}
