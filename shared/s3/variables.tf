variable "bucket_name" {
  description = "Name of the S3 bucket"
  type        = string
}

variable "force_destroy" {
  description = "Allow Terraform to delete the bucket even when it contains objects"
  type        = bool
}

variable "noncurrent_version_expiration_days" {
  description = "Number of days before noncurrent object versions are deleted"
  type        = number
}

variable "tags" {
  description = "Tags to apply to the S3 bucket"
  type        = map(string)
  default     = {}
}

variable "cloudfront_distribution_arn" {
  description = "ARN of the CloudFront distribution allowed to access the S3 bucket"
  type        = string
}