terraform {
  backend "s3" {
    bucket         = "three-tier-app-saurabh"
    key            = "eks-tf"
    region         = "ap-south-1"
    dynamodb_table = "your-lock-table"
  }
}