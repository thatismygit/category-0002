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

variable "engine" {
  description = "The database engine to use"
  type        = string
}

variable "engine_version" {
  description = "The version of the database engine to use"
  type        = string
}

variable "db_instance_class" {
  description = "The instance type of the RDS instance"
  type        = string
}

variable "allocated_storage" {
  description = "The allocated storage in gigabytes"
  type        = number
}

variable "max_allocated_storage" {
  description = "The maximum allocated storage in gigabytes"
  type        = number
}

variable "username" {
  description = "The master username for the database"
  type        = string
}

variable "db_port" {
  description = "The port on which the database accepts connections"
  type        = number
}

variable "storage_type" {
  description = "The storage type to be associated with the RDS instance"
  type        = string
}

# variable "app_security_group_id" {
#   description = "The security group ID of the application that will access the RDS instance"
#   type        = string
# }

variable "publicly_accessible" {
  description = "Whether the RDS instance should be publicly accessible"
  type        = bool
}

variable "multi_az" {
  description = "Whether the RDS instance should be deployed in multiple availability zones"
  type        = bool
}

variable "deletion_protection" {
  description = "Whether to enable deletion protection for the RDS instance"
  type        = bool
}

variable "skip_final_snapshot" {
  description = "Whether to skip the final snapshot when deleting the RDS instance"
  type        = bool
}

variable "auto_minor_version_upgrade" {
  description = "Whether to enable automatic minor version upgrades for the RDS instance"
  type        = bool
}

variable "copy_tags_to_snapshot" {
  description = "Whether to copy tags to snapshots created from the RDS instance"
  type        = bool
}

# variable "private_subnet_ids" {
#   description = "A list of private subnet IDs for the RDS and Laravel instances"
#   type        = list(string)
# }

variable "noncurrent_version_expiration_days" {
  description = "The number of days after which noncurrent versions of objects in the S3 bucket will be deleted"
  type        = number
}

variable "force_destroy" {
  description = "Whether to force destroy the S3 bucket even if it contains objects"
  type        = bool
}

variable "cloudfront_name" {
  description = "Name used for CloudFront resources"
  type        = string
}

variable "bucket_name" {
  description = "S3 bucket name"
  type        = string
}

# variable "s3_bucket_regional_domain_name" {
#   description = "Regional domain name of the S3 bucket"
#   type        = string
# }

variable "default_root_object" {
  description = "Default object served by CloudFront"
  type        = string
  default     = "index.html"
}

variable "price_class" {
  description = "CloudFront price class"
  type        = string
  default     = "PriceClass_100"
}

variable "is_ipv6_enabled" {
  description = "Enable IPv6"
  type        = bool
  default     = true
}

variable "comment" {
  description = "CloudFront distribution comment"
  type        = string
  default     = ""
}

variable "default_ttl" {
  description = "Default cache TTL in seconds"
  type        = number
  default     = 86400
}

variable "max_ttl" {
  description = "Maximum cache TTL in seconds"
  type        = number
  default     = 31536000
}

variable "min_ttl" {
  description = "Minimum cache TTL in seconds"
  type        = number
  default     = 0
}

variable "ami_id" {
  description = "AMI ID for the Laravel EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

# variable "vpc_id" {
#   description = "VPC ID"
#   type        = string
# }

# variable "subnet_id" {
#   description = "Private subnet ID for the EC2 instance"
#   type        = string
# }

# variable "alb_security_group_id" {
#   description = "Security group ID of the ALB"
#   type        = string
# }

# variable "rds_secret_arn" {
#   description = "ARN of the RDS master user secret"
#   type        = string
# }

# variable "s3_bucket_arn" {
#   description = "ARN of the S3 bucket used by Laravel"
#   type        = string
# }

variable "user_data" {
  description = "User data script for Laravel EC2"
  type        = string
  default     = ""
}

variable "tags" {
  description = "Tags for rushtv resources"
  type        = map(string)
  default     = {}
}

# variable "cloudfront_distribution_arn" {
#   description = "ARN of the CloudFront distribution allowed to access the S3 bucket"
#   type        = string
# }

# variable "target_group_arn" {
#   description = "ARN of the ALB target group for Laravel instances"
#   type        = string
# }

variable "desired_capacity" {
  description = "Desired number of Laravel instances"
  type        = number
}

variable "min_size" {
  description = "Minimum number of Laravel instances"
  type        = number
}

variable "max_size" {
  description = "Maximum number of Laravel instances"
  type        = number
}

variable "name" {
  description = "Name of the Application Load Balancer"
  type        = string
}

# variable "domain_name" {
#   description = "The domain name for the ACM certificate"
#   type        = string
# }

# variable "aliases" {
#   description = "Custom domains for CloudFront"
#   type        = list(string)
# }

variable "ssh_allowed_cidr" {
  description = "CIDR block allowed for SSH access"
  type        = string
}

variable "key_name" {
  description = "Name of the EC2 key pair for SSH access"
  type        = string
}