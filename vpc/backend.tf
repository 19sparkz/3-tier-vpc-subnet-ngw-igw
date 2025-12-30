terraform {
  backend "s3" {
    bucket = "19spkzbkt2.0"
    key    = "vpc-project/terraform.tfstate"
    region = "eu-central-1"

  }
}

