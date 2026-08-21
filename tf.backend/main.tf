terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.57.1"
    }
  }
  backend "s3" {
    bucket = "demo-farman-log-12b989b8b3ffe0e4"
    key = "backend.tfstate"
    region = "ap-south-1"
  }
}

provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "new_vm" {
  ami           = "ami-035827357e3c7e810"
  instance_type = "t3.nano"

  subnet_id = "subnet-06ca1f8bd2b89f766"

  tags = {
    Name = "Terraform-EC2"
  }
}