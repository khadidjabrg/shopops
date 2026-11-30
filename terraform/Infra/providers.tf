terraform {
  required_version = ">= 1.6"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  backend "s3" {
    bucket         = "shopops-tfstate-oumnia"
    key            = "shopops/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "shopops-tflock"
  }
}

provider "aws" {
  region = "us-east-1"
}

variable "cluster_name" {
  default = "eks-shopops"
}

# Check the supported version first (see "Before apply" below)
variable "eks_version" {
  default = "1.37"
}

data "aws_iam_role" "lab_role" {
  name = "LabRole"
}

data "aws_availability_zones" "az" {
  state = "available"
}