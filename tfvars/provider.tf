terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.98.0"
    }
  }

  backend "s3" {

  }
}

provider "aws" {
  # configuration options
}

#if you run "terraform init" command in gitbash and in vs code at provider.tf file if you change any code or write any code, you should run again "terraform init -reconfigure" command.n