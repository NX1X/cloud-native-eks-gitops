# Terraform - AWS EKS Infrastructure

Infrastructure as Code that provisions the AWS environment the application runs on:
a VPC, security groups, IAM roles, and an EKS cluster with a managed node group.

## Module Layout

| Module | Responsibility |
|--------|----------------|
| `modules/vpc` | VPC, subnets, and networking for the cluster |
| `modules/security` | Security groups (external and internal) for the EKS control plane and nodes |
| `modules/iam` | IAM roles for the EKS cluster and node group |
| `modules/eks` | EKS cluster, launch template, and managed node group |

The root `main.tf` wires the modules together and passes outputs between them.

## Prerequisites

- Terraform >= 1.0
- AWS credentials configured (for example via `aws configure` or environment variables)
- An existing EC2 key pair in the target region for SSH access to the nodes

## Usage

```bash
# 1. Provide variable values (never commit real values):
cp terraform.tfvars.example terraform.tfvars
#    edit terraform.tfvars

# 2. Initialize and review:
terraform init
terraform plan

# 3. Apply:
terraform apply

# 4. Point kubectl at the new cluster (see the kubectl_command output):
aws eks --region <aws_region> update-kubeconfig --name <cluster_name>
```

## Outputs

- `eks_endpoint` - the EKS API server endpoint
- `eks_kubeconfig_certificate_authority_data` - the cluster CA data (public)
- `kubectl_command` - the `update-kubeconfig` command for the cluster

## Accessing ArgoCD and Grafana (after the platform is installed)

ArgoCD:

```bash
kubectl port-forward service/argocd-server -n argocd 8080:443
# then open https://localhost:8080
# initial admin password:
kubectl -n argocd get secret argocd-initial-admin-secret \
  -o jsonpath="{.data.password}" | base64 -d
```

Grafana:

```bash
kubectl port-forward svc/prometheus-grafana 3000:80 -n monitoring
# then open http://localhost:3000
# admin password:
kubectl get secret --namespace monitoring grafana \
  -o jsonpath="{.data.admin-password}" | base64 --decode ; echo
```

## Notes

- State files (`terraform.tfstate*`) and `terraform.tfvars` are gitignored and must
  not be committed - state can contain sensitive values in plaintext.
- The AWS region and cluster name are configurable via the `aws_region` and
  `cluster_name` variables (see `terraform.tfvars.example`), with defaults in
  `variables.tf`. Set them for your own account before applying.

> Part of the [Cloud-Native Application Deployment on AWS EKS](../README.md) final
> project. Published as a portfolio archive.
