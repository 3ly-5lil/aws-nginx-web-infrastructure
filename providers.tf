terraform {
  required_version = "= 1.14.8"

  required_providers {
    aws = {
      version = "~>6.40.0"
      source  = "hashicorp/aws"
    }
  }

  backend "s3" {
    encrypt = true
    bucket  = "terraform-proj-backend-bucket"
  }
}

provider "aws" {
  region = var.region
}
