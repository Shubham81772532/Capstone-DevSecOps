resource "aws_iam_role" "ec2_eks_access" {
  name = "hotstar-ec2-eks-access-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy" "ec2_eks_access" {
  name = "hotstar-ec2-eks-access-policy"
  role = aws_iam_role.ec2_eks_access.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = [
        "eks:DescribeCluster"
      ]
      Resource = "*"
    }]
  })
}

resource "aws_iam_instance_profile" "ec2_eks_access" {
  name = "hotstar-ec2-eks-access-profile"
  role = aws_iam_role.ec2_eks_access.name
}