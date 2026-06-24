resource "aws_eks_cluster" "trend_eks" {
  name     = "trend-eks-cluster"
  role_arn = "arn:aws:iam::145689194017:role/trend-eks-role"

  vpc_config {
    subnet_ids = [
      aws_subnet.public_1.id,
      aws_subnet.public_2.id
    ]
  }

  tags = {
    Name = "trend-eks-cluster"
  }
}