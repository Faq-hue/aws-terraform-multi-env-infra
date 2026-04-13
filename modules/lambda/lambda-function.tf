resource "aws_lambda_function" "lambda_function" {
  function_name = "lambda_function"
  handler       = var.handler
  runtime       = var.runtime
  role          = var.role_arn
  filename      = var.filename
}
