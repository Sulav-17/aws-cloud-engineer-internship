provider "aws" {
  region  = "us-east-1"
  profile = "internship"
}

module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "5.8.1"

  name = "week-12-vpc"
  cidr = "10.2.0.0/16"

  azs             = ["us-east-1a", "us-east-1b"]
  public_subnets  = ["10.2.1.0/24", "10.2.2.0/24"]
  private_subnets = ["10.2.101.0/24", "10.2.102.0/24"]

  enable_nat_gateway = true
  single_nat_gateway = true
}

resource "aws_ecr_repository" "property_api" {
  name         = "property-api-capstone"
  force_delete = true
}

resource "aws_dynamodb_table" "properties" {
  name         = "Properties-Capstone"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "L_ListingID"

  attribute {
    name = "L_ListingID"
    type = "S"
  }
}