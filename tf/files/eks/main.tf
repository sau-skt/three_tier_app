terraform {
  required_version = ">= 1.3.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"   # ✅ THIS IS THE FIX
    }
  }
}

provider "aws" {
  region = var.region
}

data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "19.21.0"

  cluster_name    = var.cluster_name
  cluster_version = "1.29"

  vpc_id     = data.aws_vpc.default.id
  subnet_ids = data.aws_subnets.default.ids

  create_kms_key = false

  # ✅ FIX (IMPORTANT)
  cluster_encryption_config = []

  create_cluster_security_group = true
  create_node_security_group    = true

  eks_managed_node_groups = {
  default = {
    instance_types = ["t3.medium"]

    ami_type = "AL2_x86_64"   # MUST match t3 (Intel/AMD)

    min_size     = 2
    max_size     = 3
    desired_size = 2
  }
}
}