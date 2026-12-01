terraform {
  required_version = ">= 1.15.8"

  cloud {

    organization = "shani_websites"

    workspaces {
      name = "woovimovie"
    }
  }
}

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}
