variable "cluster_name" {
  description = "Name of the EKS cluster, used to tag networking resources for cluster discovery"
  type        = string
}

variable "aws_region" {
  description = "AWS region, used to derive availability zones"
  type        = string
}
