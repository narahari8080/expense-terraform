terraform {
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "6.38.0"
        }
    }

    backend "s3" {
        bucket = "expense-remote-state"
        key = "expense/dev/terraform.tfstate"
        region = "us-east-1"
        dynamodb_table = "expense-state-locking"
    }
}

provider "aws" {
    region = "us-east-1"
}