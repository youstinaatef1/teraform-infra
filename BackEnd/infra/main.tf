resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = var.vpc_name
  }
}

# resource "aws_subnet" "public1" {

#   vpc_id = aws_vpc.vpc.id

#   cidr_block = "10.0.1.0/24"

#   availability_zone = "eu-west-1a"

#   map_public_ip_on_launch = true

#   tags = {
#     Name = "public-subnet-1"
#   }
# }


# resource "aws_subnet" "public2" {

#   vpc_id = aws_vpc.vpc.id

#   cidr_block = "10.0.2.0/24"

#   availability_zone = "eu-west-1b"

#   map_public_ip_on_launch = true

#   tags = {
#     Name = "public-subnet-2"
#   }
# }
# resource "aws_internet_gateway" "gw" {
#   vpc_id = aws_vpc.vpc.id

#   tags = {
#     Name = "main"
#   }
# }

# resource "aws_route_table" "rt" {
#   vpc_id = aws_vpc.vpc.id

#   tags = {
#     Name = "example"
#   }
# }

# resource "aws_route" "r" {
#   route_table_id         = aws_route_table.rt.id
#   destination_cidr_block = "0.0.0.0/0"
#   gateway_id             = aws_internet_gateway.gw.id
# }

# resource "aws_route_table_association" "public1" {

#   subnet_id = aws_subnet.public1.id

#   route_table_id = aws_route_table.rt.id

# }


# resource "aws_route_table_association" "public2" {

#   subnet_id = aws_subnet.public2.id

#   route_table_id = aws_route_table.rt.id

# }
# resource "aws_subnet" "private1" {
#   vpc_id            = aws_vpc.vpc.id
#   cidr_block        = "10.0.3.0/24"
#   availability_zone = "eu-west-1a" # تأكد من توحيد الـ Region مع الـ Provider

#   tags = {
#     Name = "private-subnet-1"
#   }
# }

# resource "aws_subnet" "private2" {
#   vpc_id            = aws_vpc.vpc.id
#   cidr_block        = "10.0.4.0/24"
#   availability_zone = "eu-west-1b"

#   tags = {
#     Name = "private-subnet-2"
#   }
# }
# resource "aws_security_group" "web_sg" {
#   name        = "web-server-sg"
#   description = "Allow HTTP and SSH traffic"
#   vpc_id      = aws_vpc.vpc.id

  
#   ingress {
#     description = "HTTP from anywhere"
#     from_port   = 80
#     to_port     = 80
#     protocol    = "tcp"
#     cidr_blocks = ["0.0.0.0/0"]
#   }

#   ingress {
#     description = "SSH from anywhere"
#     from_port   = 22
#     to_port     = 22
#     protocol    = "tcp"
#     cidr_blocks = ["0.0.0.0/0"] # في البيئات الحقيقية يفضل وضع الـ IP الخاص بك فقط
#   }

#   # خروج حركة المرور (Egress) - السماح للسيرفر بالخروج للإنترنت لتحديث البيانات
#   egress {
#     from_port   = 0
#     to_port     = 0
#     protocol    = "-1"
#     cidr_blocks = ["0.0.0.0/0"]
#   }

#   tags = {
#     Name = "web-sg"
#   }
# }