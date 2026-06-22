terraform {
  backend "s3" {
    bucket         = "youstina1"
    key            = "assignment/alb-asg/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "youstina-terraform-lock"
    encrypt        = true
  }
}