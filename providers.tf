terraform {
  # Required version of terraform
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket       = "terraform-lab-002"
    key          = "testing/terraform.tfstat"
    region       = "eu-north-1"
    use_lockfile = true
  }
}

provider "aws" {
  region = "eu-north-1"
  default_tags {
    tags = merge(local.common_tags, 
      {Name = local.app_name}
    )
  }
}