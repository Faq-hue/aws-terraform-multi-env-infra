terraform {
  backend "s3" {
    bucket = "tf-backend067"
    key    = "modules/s3/terraform.tfstate"
    region = "us-east-1"
  }
  required_version = ">= 0.13.0"

  required_providers {
    aws = {
      version = ">= 2.7.0"
      source  = "hashicorp/aws"
    }
  }

}