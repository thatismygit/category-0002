resource "aws_s3_bucket_policy" "cloudfront_media" {
  bucket = data.terraform_remote_state.platform.outputs.s3_bucket_name

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid    = "AllowCloudFrontReadRushtv"
        Effect = "Allow"

        Principal = {
          Service = "cloudfront.amazonaws.com"
        }

        Action = [
          "s3:GetObject"
        ]

        Resource = "${data.terraform_remote_state.platform.outputs.s3_bucket_arn}/rushtv/media/*"

        Condition = {
          StringEquals = {
            "AWS:SourceArn" = module.cloudfront.distribution_arn
          }
        }
      },
      {
        Sid    = "AllowCloudFrontReadWoovimovie"
        Effect = "Allow"

        Principal = {
          Service = "cloudfront.amazonaws.com"
        }

        Action = [
          "s3:GetObject"
        ]

        Resource = "${data.terraform_remote_state.platform.outputs.s3_bucket_arn}/woovimovie/media/*"

        Condition = {
          StringEquals = {
            "AWS:SourceArn" = var.woovimovie_cloudfront_distribution_arn
          }
        }
      }
    ]
  })
}
