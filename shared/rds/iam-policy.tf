resource "aws_iam_policy" "ec2_rds_secret" {
  name = "ec2-rds-secret-read"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Action = [
          "secretsmanager:GetSecretValue"
        ]

        Resource = aws_db_instance.main.master_user_secret[0].secret_arn
      }
    ]
  })
}

