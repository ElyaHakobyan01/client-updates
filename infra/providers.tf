provider "aws" {
  region = var.region

  default_tags {
    tags = {
      project = "client-updates"
      env     = var.env
    }
  }
}