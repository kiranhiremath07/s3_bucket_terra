terraform {
  required_version = "~> 1.14.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  backend "s3" {
    bucket = "kiran-terraform-demo-12345"
    key = "Dev/terraform.tfstate"
    region = "ap-south-1"
    encrypt = true
    use_lockfile = true    
  }
}

