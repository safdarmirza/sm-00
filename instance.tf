terraform {
  required_version = ">= 1.3"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "example" {
  ami           = "ami-068c0051b15cdb816"
  instance_type = "t2.micro"
  subnet_id = "subnet-05e8144c67488446a"
  associate_public_ip_address = true

  tags = {
    Name = "SM_EC2"
  }
}

