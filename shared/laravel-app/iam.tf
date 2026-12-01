resource "aws_iam_role" "ec2" {
  name = "${var.name}-instance-ec2-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Principal = {
          Service = "ec2.amazonaws.com"
        }

        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = var.tags
}


resource "aws_iam_instance_profile" "ec2" {
  name = "${var.name}-instance-ec2-profile"

  role = aws_iam_role.ec2.name
}


resource "aws_iam_policy" "rds_secret" {
  name = "${var.name}-instance-rds-secret-read"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Action = [
          "secretsmanager:GetSecretValue"
        ]

        Resource = var.rds_secret_arn
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "rds_secret" {
  role       = aws_iam_role.ec2.name
  policy_arn = aws_iam_policy.rds_secret.arn
}

resource "aws_iam_policy" "s3" {
  name = "${var.name}-instance-s3-access"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Action = [
          "s3:ListBucket"
        ]

        Resource = var.s3_bucket_arn
      },
      {
        Effect = "Allow"

        Action = [
          "s3:GetObject",
          "s3:GetObjectTagging",
          "s3:PutObject",
          "s3:PutObjectTagging",
          "s3:DeleteObject"
        ]

        Resource = "${var.s3_bucket_arn}/*"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "s3" {
  role       = aws_iam_role.ec2.name
  policy_arn = aws_iam_policy.s3.arn
}