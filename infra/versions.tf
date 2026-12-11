terraform {
  required_version = ">= 1.10"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket       = "elya-tfstate-345645103553-eu-central-1-an"
    key          = "client-updates/dev/terraform.tfstate"
    region       = "eu-central-1"
    use_lockfile = true
  }
}
