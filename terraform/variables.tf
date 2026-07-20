variable "aws_region" {
  description = "AWS region to deploy the cluster into"
  type        = string
  default     = "eu-north-1"
}

variable "cluster_name" {
  description = "Name of the EKS cluster (also used to tag and name cluster resources)"
  type        = string
  default     = "eks-demo-cluster"
}

variable "ec2_ssh_key_name" {
  description = "Name of an existing EC2 key pair to use for SSH access to the nodes"
  type        = string
}

variable "node_group_config" {
  description = "Configuration for the EKS node group"
  type = object({
    desired_size  = number
    max_size      = number
    min_size      = number
    instance_type = string
    disk_size     = number
  })
}
