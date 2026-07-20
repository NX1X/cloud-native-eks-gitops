# main.tf
provider "aws" {
  region = var.aws_region
}

module "vpc" {
  source       = "./modules/vpc"
  cluster_name = var.cluster_name
  aws_region   = var.aws_region
}

module "security" {
  source = "./modules/security"
  vpc_id = module.vpc.vpc_id
}

module "eks" {
  source              = "./modules/eks"
  cluster_name        = var.cluster_name
  vpc_id              = module.vpc.vpc_id
  subnet_ids          = module.vpc.subnet_ids
  security_group_ids  = [module.security.eks_external_sg_id, module.security.eks_internal_sg_id]
  cluster_role_arn    = module.iam.eks_cluster_role_arn
  node_group_role_arn = module.iam.eks_node_group_role_arn
  ec2_ssh_key_name    = var.ec2_ssh_key_name
  node_group_config   = var.node_group_config
}

module "iam" {
  source = "./modules/iam"
}
