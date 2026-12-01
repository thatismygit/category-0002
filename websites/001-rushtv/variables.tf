# ---------------------------------
# Website identity
# ---------------------------------

variable "name" {
  description = "Name of the Nightflix application"
  type        = string
}


# ---------------------------------
# Domain / CloudFront
# ---------------------------------

variable "domain_name" {
  description = "Primary domain name for Nightflix"
  type        = string
}

variable "aliases" {
  description = "Domain aliases for CloudFront"
  type        = list(string)
}

variable "cloudfront_name" {
  description = "Name of the Nightflix CloudFront distribution"
  type        = string
}


# ---------------------------------
# EC2 / Application
# ---------------------------------

variable "ami_id" {
  description = "AMI ID used by Nightflix EC2 instances"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for Nightflix"
  type        = string
}

variable "desired_capacity" {
  description = "Desired number of Nightflix EC2 instances"
  type        = number
}

variable "min_size" {
  description = "Minimum number of Nightflix EC2 instances"
  type        = number
}

variable "max_size" {
  description = "Maximum number of Nightflix EC2 instances"
  type        = number
}


# ---------------------------------
# SSH
# ---------------------------------

variable "ssh_allowed_cidr" {
  description = "CIDR block allowed to connect to Nightflix EC2 instances using SSH"
  type        = string
}

variable "key_name" {
  description = "AWS EC2 key pair name used for SSH"
  type        = string
}


# ---------------------------------
# Tags
# ---------------------------------

variable "tags" {
  description = "Tags for Nightflix resources"
  type        = map(string)
  default     = {}
}

variable "aws_region" {
  description = "The AWS region to deploy resources in"
  type        = string
}

variable "woovimovie_cloudfront_distribution_arn" {
  description = "CloudFront distribution ARN for Woovimovie media access"
  type        = string
}
