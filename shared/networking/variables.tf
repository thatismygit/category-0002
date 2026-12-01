variable "vpc_cidr_block" {
  description = "The CIDR block for the VPC"
  type        = string
}

variable "aws_region" {
  description = "The AWS region to deploy resources in"
  type        = string
}

variable "public_subnet_cidr_block" {
  description = "The CIDR block for public subnet"
  type        = map(string)
}

variable "private_subnet_cidr_block" {
  description = "The CIDR block for private subnet"
  type        = map(string)
}

variable "aws_azs" {
  description = "The AWS availability zone to deploy resources in"
  type        = list(string)
}