terraform {
  required_version = ">= 1.2"

  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "~> 5.92"
    }
  }


  backend "s3" {
    bucket = "aswin0101012001-tfstate"
    key = "secrets/terraform.tfstate"
    region = "us-east-1"
    use_lockfile = true
    
  }
}

provider "aws" {
    region = "us-east-1"
  
}
