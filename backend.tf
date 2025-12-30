terraform {
  backend "s3" {
    bucket  = "spksbt2.0"
    key     = "vpc-project1/terraform.tfstate"
    region  = "eu-central-1"
  }
}