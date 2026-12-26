resource "aws_eks_access_entry" "jenkins_ec2" {
  cluster_name  = module.eks.cluster_name
  principal_arn = aws_iam_role.ec2_eks_access.arn
  type          = "STANDARD"

  depends_on = [
    module.eks
  ]
}

resource "aws_eks_access_policy_association" "jenkins_ec2_admin" {
  cluster_name  = module.eks.cluster_name
  principal_arn = aws_iam_role.ec2_eks_access.arn

  policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"

  access_scope {
    type = "cluster"
  }

  depends_on = [
    aws_eks_access_entry.jenkins_ec2
  ]
}