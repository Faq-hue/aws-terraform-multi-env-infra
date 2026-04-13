variable "environment" {
  type        = string
  default     = ""
  description = "The environment for the S3 bucket."
}

variable "bucket_name" {
  type        = string
  default     = ""
  description = "The name of the S3 bucket."
}
