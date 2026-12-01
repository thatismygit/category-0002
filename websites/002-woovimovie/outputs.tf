output "cloudfront_distribution_arn" {
  description = "Woovimovie CloudFront distribution ARN"
  value       = module.cloudfront.distribution_arn
}
