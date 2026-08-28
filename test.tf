#output "test_message" {
#  value       = "Hello"
#  description = "TFE Agent test output"
#}

terraform {
  required_version = ">= 1.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0.0"
    }
  }
}


# 1. 테스트용 VPC 생성
resource "aws_vpc" "test_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true
  tags = {
    Name        = "test-vpc-hc"
  }
}
