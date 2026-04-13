    variable "handler" {
      description = "The function within your code that Lambda calls to begin execution."
      type        = string
    }

    variable "runtime" {
        description = "The runtime environment for the Lambda function."
        type        = string
    }   
    variable "role_arn" {
        description = "The ARN of the IAM role that Lambda assumes when it executes your function."
        type        = string
    }

    variable "environment" {
      type = string
   }


    variable "filename" {
      type = string
    }
    
    variable "env_vars" {
      type = map(string)
    }
    
    variable "function_name" {
      type        = string
      description = "The name of the Lambda function."
    }
    
    variable "invoke_arn" {
      description = "The ARN of the Lambda function to be invoked by API Gateway."
      type        = string
    }


