resource "aws_eks_node_group" "trend_nodes" {
  cluster_name    = aws_eks_cluster.trend_eks.name
  node_group_name = "trend-worker-nodes"
  node_role_arn   = aws_iam_role.trend_eks_nodegroup_role.arn

  subnet_ids = [
    aws_subnet.public_1.id,
    aws_subnet.public_2.id
  ]

  scaling_config {
    desired_size = 2
    max_size     = 2
    min_size     = 1
  }

  instance_types = ["t3.micro"]

  depends_on = [
    aws_iam_role_policy_attachment.worker_node_policy,
    aws_iam_role_policy_attachment.cni_policy,
    aws_iam_role_policy_attachment.ecr_readonly
  ]
}