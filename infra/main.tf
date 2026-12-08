terraform {
  required_version = ">= 1.6"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Enable once you have created a state bucket (see README).
  # backend "s3" {
  #   bucket       = "YOUR-UNIQUE-STATE-BUCKET"
  #   key          = "client-updates/dev/terraform.tfstate"
  #   region       = "eu-central-1"
  #   use_lockfile = true
  # }
}

variable "region" {
  type    = string
  default = "eu-central-1"
}

variable "env" {
  type    = string
  default = "dev"
}

provider "aws" {
  region = var.region

  default_tags {
    tags = {
      project = "client-updates"
      env     = var.env
    }
  }
}

resource "aws_vpc" "main" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "client-updates-${var.env}"
  }
}

output "vpc_id" {
  value = aws_vpc.main.id
}
