provider "aws" {
  region = "us-east-1"
}

########################
# IAM Group
########################

resource "aws_iam_group" "developers" {
  name = "Developers"
}

########################
# IAM User
########################

resource "aws_iam_user" "developer1" {
  name = "developer1"

  tags = {
    Team = "DevOps"
  }
}

########################
# Add User to Group
########################

resource "aws_iam_group_membership" "developers_members" {
  name = "developers-members"

  users = [
    aws_iam_user.developer1.name
  ]

  group = aws_iam_group.developers.name
}

########################
# Custom IAM Policy
########################

resource "aws_iam_policy" "s3_readonly" {

  name = "S3ReadOnlyPolicy"

  policy = jsonencode({

    Version = "2012-10-17"

    Statement = [

      {
        Effect = "Allow"

        Action = [
          "s3:GetObject",
          "s3:ListBucket"
        ]

        Resource = "*"
      }
    ]
  })
}

########################
# Attach Policy to Group
########################

resource "aws_iam_group_policy_attachment" "group_attach" {

  group      = aws_iam_group.developers.name
  policy_arn = aws_iam_policy.s3_readonly.arn
}

########################
# IAM Role
########################

resource "aws_iam_role" "ec2_role" {

  name = "EC2-S3-Role"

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
}

########################
# Attach Policy to Role
########################

resource "aws_iam_role_policy_attachment" "role_attach" {

  role       = aws_iam_role.ec2_role.name
  policy_arn = aws_iam_policy.s3_readonly.arn
}

########################
# Instance Profile
########################

resource "aws_iam_instance_profile" "ec2_profile" {

  name = "EC2Profile"

  role = aws_iam_role.ec2_role.name
}