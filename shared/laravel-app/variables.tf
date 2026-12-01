variable "ami_id" {
  description = "AMI ID for the Laravel EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "alb_security_group_id" {
  description = "Security group ID of the ALB"
  type        = string
}

variable "app_security_group_id" {
  description = "Security group ID for the Laravel application"
  type        = string
}

variable "rds_secret_arn" {
  description = "ARN of the RDS master user secret"
  type        = string
}

variable "s3_bucket_arn" {
  description = "ARN of the S3 bucket used by Laravel"
  type        = string
}

variable "user_data" {
  description = "User data script for Laravel EC2"
  type        = string
  default     = ""
}

variable "tags" {
  description = "Tags for Laravel resources"
  type        = map(string)
  default     = {}
}

variable "name" {
  description = "Name prefix for resources"
  type        = string
}

variable "s3_bucket_name" {
  description = "Name of the S3 bucket used by Laravel"
  type        = string
}

variable "db_name" {
  description = "Name of the RDS database"
  type        = string
}

variable "target_group_arn" {
  description = "ARN of the ALB target group for Laravel instances"
  type        = string
}

variable "desired_capacity" {
  description = "Desired number of Laravel instances"
  type        = number
  default     = 2
}

variable "min_size" {
  description = "Minimum number of Laravel instances"
  type        = number
  default     = 2
}

variable "max_size" {
  description = "Maximum number of Laravel instances"
  type        = number
  default     = 2
}

variable "ssh_allowed_cidr" {
  description = "CIDR block allowed for SSH access"
  type        = string
}

variable "key_name" {
  description = "Name of the EC2 key pair for SSH access"
  type        = string
}

variable "subnet_ids" {
  description = "Subnet IDs where Laravel EC2 instances are deployed"
  type        = list(string)
}

