resource "aws_cloudfront_origin_access_control" "s3" {
  name                              = "${var.cloudfront_name}-oac"
  description                       = "OAC for ${var.cloudfront_name} S3 bucket"
  origin_access_control_origin_type = "s3"

  signing_behavior = "always"
  signing_protocol = "sigv4"
}

data "aws_s3_bucket" "media" {
  bucket = regex("^arn:[^:]+:s3:::(.+)$", var.s3_bucket_arn)[0]
}
