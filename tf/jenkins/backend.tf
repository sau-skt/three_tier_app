terraform {
  backend "s3" {
    bucket         = "three-tier-app-saurabh"
    key            = "jenkins-tf"
    region         = "ap-south-1"
    dynamodb_table = "your-lock-table"
  }
}