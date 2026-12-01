variable "cloudfront_name" {
  description = "Name used for CloudFront resources"
  type        = string
}

variable "alb_dns_name" {
  description = "DNS name of the Application Load Balancer"
  type        = string
}

variable "default_root_object" {
  description = "Default object served by CloudFront"
  type        = string
  default     = ""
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
  default     = 0
}

variable "max_ttl" {
  description = "Maximum cache TTL in seconds"
  type        = number
  default     = 0
}

variable "min_ttl" {
  description = "Minimum cache TTL in seconds"
  type        = number
  default     = 0
}

variable "tags" {
  description = "Tags for CloudFront"
  type        = map(string)
  default     = {}
}

variable "acm_certificate_arn" {
  description = "ARN of the ACM certificate for CloudFront"
  type        = string
}

variable "aliases" {
  description = "Custom domains for CloudFront"
  type        = list(string)
}

variable "s3_bucket_arn" {
  description = "ARN of the S3 bucket used for CloudFront media"
  type        = string
}

variable "name" {
  description = "Name of the application"
  type        = string
}