provider "aws" {
  region = "us-east-1"
}

module "iam" {
  source = "../../modules/iam"
}

module "lambda" {
  source        = "../../modules/lambda"
  function_name = var.function_name
  environment   = var.environment
  invoke_arn    = var.invoke_arn
  handler       = "index.handler"
  runtime       = "nodejs18.x"
  role_arn      = module.iam.role_arn
  filename      = data.archive_file.lambda.output_path

  env_vars = {
    STAGE = "dev"
  }
}

data "archive_file" "lambda" {
  type        = "zip"
  source_file = "${path.module}/../../modules/lambda/index.js"
  output_path = "${path.module}/lambda.zip"
}

module "api_gateway" {
  source               = "../../modules/api_gateway"
  aws_region           = var.aws_region
  name                 = var.name
  environment          = var.environment
  lambda_invoke_arn    = module.lambda.invoke_arn
  lambda_function_name = module.lambda.function_name
}

module "s3" {
  source      = "../../modules/s3"
  bucket_name = "tf-backend067"
  environment = var.environment
}