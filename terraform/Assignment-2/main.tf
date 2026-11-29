terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "eu-west-2"
}

module "network" {
  source       = "../modules/network"
  my_public_ip = var.my_public_ip
  name_tag = var.name_tag
}

module "iam" {
  source = "../modules/iam"
  name_tag = var.name_tag
  iam_name_tag = var.iam_name_tag
}