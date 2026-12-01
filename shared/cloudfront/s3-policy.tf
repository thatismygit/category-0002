# S3 bucket policy is managed by the platform/S3 layer.
# CloudFront only defines the distribution and OAC.

# data "aws_caller_identity" "current" {}

# resource "aws_s3_bucket_policy" "cloudfront_media" {
#   bucket = data.aws_s3_bucket.media.id

#   policy = jsonencode({
#     Version = "2012-10-17"

#     Statement = [
#       {
#         Sid    = "AllowCloudFrontRead"
#         Effect = "Allow"

#         Principal = {
#           Service = "cloudfront.amazonaws.com"
#         }

#         Action = [
#           "s3:GetObject"
#         ]

#         Resource = "${var.s3_bucket_arn}/${var.name}/media/*"

#         Condition = {
#           StringEquals = {
#             "AWS:SourceArn" = aws_cloudfront_distribution.main.arn
#           }
#         }
#       }
#     ]
#   })
# }

