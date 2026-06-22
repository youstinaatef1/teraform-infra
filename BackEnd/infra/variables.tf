variable "vpc_cidr" {
  description = "VPC CIDR Block"
  type        = string
  default     = "10.20.0.0/16"
}

# variable "vpc_name" {
#   type = string
# }
variable "aws_region" {
  description = "AWS Region"
  type        = string
  default     = "us-east-1"
}
variable "instance_type" {
  description = "EC2 Instance Type"
  type        = string
  default     = "t2.micro"
}