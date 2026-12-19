terraform {
  #safe minimum for modern Terraform
  required_version = ">= 1.5.0"

  required_providers {
    google = {
      source = "hashicorp/google"
      #  the ~> means "allow 6.x but not 7.0"
      version = "~> 6.0"
    }
  }
}