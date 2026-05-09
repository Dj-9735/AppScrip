module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "21.20.0"

  name    = "eks_cluster"
  kubernetes_version = var.kubernetes_version

  vpc_id = module.vpc.vpc_id
  subnet_ids      = module.vpc.private_subnets

  enable_irsa = true

  tags = {
    Environment = "dev"
    Terraform   = "true"
  }

  eks_managed_node_groups = {
    ami_type               = "AL2023_x86_64_STANDARD"
    instance_types         = ["t3.medium"]
    vpc_security_group_ids = [aws_security_group.all_worker_mgmt.id]

    min_size     = 2
    max_size     = 6
    desired_size = 2
  }

  
}
