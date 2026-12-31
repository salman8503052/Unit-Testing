terraform {
backend "s3" {
  bucket= "student-mern-tfstate-683091267988"
  key    = "terraform.tfstate"
    region = "us-east-1"
  }
  required_version = ">= 1.5.0"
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

variable "aws_region" {
  type    = string
  default = "us-east-1"
}
resource "aws_ecr_repository" "frontend" {
  name                 = "student-mern-frontend"
  image_tag_mutability = "MUTABLE"
  image_scanning_configuration {
    scan_on_push = true
  }
}
resource "aws_ecr_repository" "backend" {
  name                 = "student-mern-backend"
  image_tag_mutability = "MUTABLE"
  image_scanning_configuration {
    scan_on_push = true
  }
}
output "frontend_ecr_url" {
  value = aws_ecr_repository.frontend.repository_url
}
output "backend_ecr_url" {
  value = aws_ecr_repository.backend.repository_url
}
