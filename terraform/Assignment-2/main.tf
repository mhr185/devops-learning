terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
    cloudinit = {
      source  = "hashicorp/cloudinit"
      version = "~> 2.0"
    }
  }
  required_version = ">= 1.17.0"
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

module "ec2" {
  source = "../modules/ec2"
  user_data_base64 = data.cloudinit_config.wordpress.rendered
  subnet_id           = module.network.subnet_id
  security_group_id   = module.network.security_group_id
  instance_profile_id = module.iam.instance_profile_id
  instance_type       = var.instance_type
  name_tag = var.name_tag
  ami_id = var.ami_id
}