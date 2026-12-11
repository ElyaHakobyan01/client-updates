terraform {
  required_version = ">= 1.10"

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
