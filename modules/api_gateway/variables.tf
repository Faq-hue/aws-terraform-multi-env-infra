variable "name" {
  description = "The name of the API Gateway."
  type        = string
}

variable "environment" {
  description = "The environment for the API Gateway."
  type        = string
}

variable "lambda_invoke_arn" {
  description = "The ARN of the Lambda function to be invoked by API Gateway."
  type        = string
}

variable "lambda_function_name" {
  type        = string
  description = "The name of the Lambda function to be invoked by API Gateway."
}

variable "aws_region" {
  description = "The AWS region where resources will be created."
  type        = string
}
