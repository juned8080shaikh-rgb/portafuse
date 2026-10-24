resource "aws_iam_role_policy" "product_images" {
  name = "${var.name_prefix}-product-images"
  role = aws_iam_role.demo_ec2.id

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid    = "UploadAndCleanUpProductImages"
        Effect = "Allow"

        Action = [
          "s3:PutObject",
          "s3:AbortMultipartUpload",
          "s3:DeleteObject"
        ]

        Resource = "arn:aws:s3:::portafuse-product-images-shaikh2026/products/*"
      },
      {
        Sid      = "AllowPrivateUploadACL"
        Effect   = "Allow"
        Action   = "s3:PutObjectAcl"
        Resource = "arn:aws:s3:::portafuse-product-images-shaikh2026/products/*"

        Condition = {
          StringEquals = {
            "s3:x-amz-acl" = "private"
          }
        }
      }
    ]
  })
}