# terraform {
#   backend "s3" {
#     bucket         = "youstina1"
#     key            = "assignment/alb-asg/terraform.tfstate" 
#     region         = "us-east-1"         
#     dynamodb_table = "youstina-terraform-lock" 
#     encrypt        = true                
#   }
# }
terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}