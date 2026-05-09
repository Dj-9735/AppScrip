module "vpc" {
source  = "terraform-aws-modules/vpc/aws"
version = "6.6.0"

name = "vpc_eks"
cidr = var.vpc_cidr

azs             = var.availability_zone
public_subnets  = var.public_subnet_cidr
private_subnets = var.private_subnet_cidr
enable_nat_gateway   = true
single_nat_gateway   = true
enable_dns_hostnames = true
enable_dns_support   = true


}