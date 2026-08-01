locals {
  app_name = "demo-app"
  common_tags = {
      Managed_By = "Terraform"
      Project    = "Terraform Training"
      App = "${var.environment}-${local.app_name}"
      Version = 1.0
  }
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"

}

variable "vpc_name" {
  description = "VPC name variable"
  type        = string
  default     = "terraform-course-updates"
}

variable "environment" {
  description = "Environment name for tagging"
  type        = string
  default     = "learning-terraform"
}

# Subnet Variables
variable "public_subnet_cidr" {
  description = "CIDR block for public subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  description = "CIDR block for private subnet"
  type        = string
  default     = "10.0.2.0/24"
}

variable "availability_zone" {
  description = "Availability zone for subnets"
  type        = string
  default     = "us-east-1a"
}

variable "subnet_name" {
  description = "Name of the subnet"
  type        = string
  default     = "public-subnet"
}