terraform {
  backend "s3" {
    bucket = "terraform-backend-config-srish-demo" # Replace with your S3 bucket name
    key    = "terraform.tfstate"
    region = "us-east-1" # Replace with your desired AWS region
  }
}