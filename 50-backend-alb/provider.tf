terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.54"
    }
  }

#remote state storage location
backend "s3" {
    bucket         = "remote-state-90s-dev2"
    key            = "roboshop-backend-alb.tfstate" #need to check if name is correct
    region         = "us-east-1"
    encrypt        = true
    
    # Enable native S3 state locking (Available in Terraform 1.10+)
    use_lockfile   = true 
  }

}

# Configure the AWS Provider
provider "aws" {
  region = "us-east-1"
}