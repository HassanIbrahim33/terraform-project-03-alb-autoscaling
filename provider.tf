
provider "aws" {
  region = var.aws_region

  default_tags {

    tags = {
      Name        = var.project_name
      Environment = var.environment
      managed_by  = "Terraform"
    }
  }
}