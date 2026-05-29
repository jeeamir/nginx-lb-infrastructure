terraform {
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "~> 5.0"
        }
    }

    backend "s3" {
    bucket = "nginx-lb-terraform-state"
    key    = "terraform.tfstate"
    region = "eu-north-1"
  }
}

provider "aws" {
    region = var.aws_region
}