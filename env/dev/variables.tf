variable "aws_region" {
  description = "The AWS region where resources will be created."
  type        = string
}

variable "aws_access_key" {
  description = "The AWS access key for authentication."
  type        = string
  sensitive   = true
}
variable "aws_secret_key" {
  description = "The AWS secret key for authentication."
  type        = string
  sensitive   = true
}

variable "name" {
  type = string
}

variable "environment" {
  type = string
}

variable "lambda_role_arn" {
  description = "ARN of the IAM role for Lambda execution."
  type        = string
}

variable "filename" {
  description = "The path to the Lambda deployment package."
  type        = string
}

variable "invoke_arn" {
  description = "The ARN of the Lambda function to be invoked by API Gateway."
  type        = string
}

variable "function_name" {
  type        = string
  description = "The name of the Lambda function."
}
