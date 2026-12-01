resource "aws_cloudfront_distribution" "main" {

  enabled = true

  comment = "CloudFront for ${var.cloudfront_name}"

  is_ipv6_enabled = var.is_ipv6_enabled

  price_class = var.price_class

  aliases = var.aliases

  origin {
    domain_name = var.alb_dns_name

    origin_id = "alb-${var.cloudfront_name}"

    custom_origin_config {
      http_port              = 80
      https_port             = 443
      origin_protocol_policy = "https-only"

      origin_ssl_protocols = [
        "TLSv1.2"
      ]
    }
  }

  origin {
    domain_name = data.aws_s3_bucket.media.bucket_regional_domain_name

    origin_id = "s3-${var.cloudfront_name}"

    origin_path = "/${var.name}"

    origin_access_control_id = aws_cloudfront_origin_access_control.s3.id
  }

  default_cache_behavior {
    target_origin_id = "alb-${var.cloudfront_name}"

    allowed_methods = [
      "GET",
      "HEAD",
      "OPTIONS",
      "PUT",
      "POST",
      "PATCH",
      "DELETE"
    ]

    cached_methods = [
      "GET",
      "HEAD"
    ]

    viewer_protocol_policy = "redirect-to-https"

    cache_policy_id = data.aws_cloudfront_cache_policy.caching_disabled.id
    origin_request_policy_id = "216adef6-5c7f-47e4-b989-5492eafa07d3"
  }

  ordered_cache_behavior {
    path_pattern = "/media/*"

    target_origin_id = "s3-${var.cloudfront_name}"

    allowed_methods = [
      "GET",
      "HEAD",
      "OPTIONS"
    ]

    cached_methods = [
      "GET",
      "HEAD"
    ]

    viewer_protocol_policy = "redirect-to-https"

    cache_policy_id = data.aws_cloudfront_cache_policy.caching_optimized.id
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    acm_certificate_arn = var.acm_certificate_arn

    ssl_support_method = "sni-only"

    minimum_protocol_version = "TLSv1.2_2021"
  }

  tags = var.tags
}
