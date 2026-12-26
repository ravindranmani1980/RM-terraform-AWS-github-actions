 terraform {
    required_providers {
        aws = {
            source  = "hashicorp/aws"
            version = ">= 5.0"
        }
    }
}
provider "aws" {
  region = "us-east-1"
}
resource "aws_vpc" "Ravindran-Terraform-Demo" {
  cidr_block = "10.101.0.0/16"
  tags = {
    Name = "ravindran-demo-vpc"
  }
}
resource "aws_subnet" "Ravindran-Terraform-Demo-subnet-Public" {
  vpc_id     = aws_vpc.Ravindran-Terraform-Demo.id
  cidr_block = "10.101.1.0/24"
  tags = {
    Name = "Ravindran-demo-public-subnet"
  }
}
resource "aws_subnet" "Ravindran-Terraform-Demo-subnet-private" {
  vpc_id     = aws_vpc.Ravindran-Terraform-Demo.id
  cidr_block = "10.101.2.0/24"
  tags = {
    Name = "Ravindran-demo-private-subnet"ß
  }
}
resource "aws_internet_gateway" "Ravindran-Terraform-Demo-igw" {
  vpc_id = aws_vpc.Ravindran-Terraform-Demo.id
  tags = {
    Name = "Ravindran-Terraform-Demo-igw"
    Project = "demo"
    Owner = "ravindran"
    Env = "dev"
  }
}
resource "aws_route_table" "Ravindran-Terraform-Demo-rt" {  
  vpc_id = aws_vpc.Ravindran-Terraform-Demo.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.Ravindran-Terraform-Demo-igw.id
  }
  tags = {
    Name = "ravindran-demo-rtß"
  }
}
resource "aws_route_table_association" "Ravindran-Terraform-Demo-rt-assoc" {
  subnet_id      = aws_subnet.Ravindran-Terraform-Demo-subnet-Public.id
  route_table_id = aws_route_table.Ravindran-Terraform-Demo-rt.id
}
