# Cloud-Native Application Deployment on AWS EKS

[![Final Project](https://img.shields.io/badge/Final_Project-DevOps_Course-2ea44f?style=flat-square)](#)
[![Completed](https://img.shields.io/badge/Completed-July_2024-1f6feb?style=flat-square)](#)
[![Institution](https://img.shields.io/badge/The_Open_University-Israel-orange?style=flat-square)](#)
[![License](https://img.shields.io/badge/License-Apache_2.0-informational?style=flat-square)](LICENSE)
[![Status](https://img.shields.io/badge/Status-Archived-lightgrey?style=flat-square)](#)
[![Views](https://hits.sh/github.com/NX1X/cloud-native-eks-gitops.svg?style=flat-square&label=Views&color=6f42c1)](https://hits.sh/github.com/NX1X/cloud-native-eks-gitops/)

> Final project for a DevOps course at The Open University, completed July 2024.
> Published as a portfolio archive of past work; no longer actively maintained.

## Overview

This project takes a React / Spring Boot / MySQL application from local Docker Compose to a production-style AWS EKS cluster. It demonstrates containerization, a GitOps deployment workflow with ArgoCD, CI/CD with GitHub Actions, and observability with Prometheus and Grafana.

## Table of Contents

- [Architecture](#architecture)
- [Tech Stack](#tech-stack)
- [Repository Layout](#repository-layout)
- [Security and Quality Automation](#security-and-quality-automation)
- [Running Locally](#running-locally)
- [Deployment Pipeline](#deployment-pipeline)
- [Related Repositories](#related-repositories)
- [Credits](#credits)
- [License](#license)

## Architecture

The application has three tiers: a React frontend, a Spring Boot REST backend, and a MySQL database. Locally, the stack runs through Docker Compose. In the cloud, GitHub Actions builds the images and pushes them to Amazon ECR, and the workloads run on an AWS EKS cluster. ArgoCD watches the Kubernetes manifests and keeps the cluster in sync (GitOps), while Prometheus collects metrics and Grafana visualizes them.

## Tech Stack

| Layer | Technology |
|-------|------------|
| Frontend | React (TypeScript) |
| Backend | Spring Boot (Java, Maven) |
| Database | MySQL 8 |
| Containerization | Docker, Docker Compose |
| Registry | Amazon ECR |
| Orchestration | Kubernetes on AWS EKS |
| GitOps / CD | ArgoCD |
| CI/CD | GitHub Actions |
| Monitoring | Prometheus, Grafana |
| Code quality | SonarQube |
| Infrastructure as Code | Terraform (VPC, IAM, security groups, EKS) |

## Repository Layout

The full project spans several repositories. This one contains the application and its deployment configuration.

| Path | Description |
|------|-------------|
| `frontend/` | React application and Dockerfile |
| `backend/` | Spring Boot API and Dockerfile |
| `terraform/` | Infrastructure as Code for the AWS environment (VPC, IAM, security groups, EKS) |
| `docker-compose.yml` | Local multi-container stack for development |
| `k8s-manifests/` | Kubernetes manifests (Deployments, Services, Secrets) for EKS |
| `grafana-ingress.yaml` | Ingress for the Grafana dashboard |
| `.github/workflows/ci.yml` | CI pipeline that builds and pushes images to ECR |
| `.github/workflows/` | Security and quality automation (CodeQL, Trivy, Gitleaks) |
| `.github/renovate.json` | Renovate configuration for automated dependency updates |

The Terraform under `terraform/` provisions the VPC, IAM roles, security groups, and the EKS cluster for this project. The ArgoCD / GitOps setup and the SonarQube stage ran in the broader course environment.

## Security and Quality Automation

| Tool | Purpose |
|------|---------|
| CodeQL | Static analysis (SAST) for the Java backend and JavaScript / TypeScript frontend |
| Trivy | Vulnerability, secret, and misconfiguration scanning of dependencies, Dockerfiles, and Kubernetes manifests |
| Gitleaks | Secret scanning across the codebase |
| Renovate | Automated dependency updates (npm, Maven, Docker, GitHub Actions) with digest pinning |
| Docker secrets | Database credentials injected at runtime from files, never committed to the repository |

## Running Locally

Prerequisites: Docker and Docker Compose.

The Compose stack reads the database passwords from local secret files that are intentionally not committed. Create them first:

```bash
mkdir -p secrets
echo "your-db-password"      > secrets/db_password.txt
echo "your-db-root-password" > secrets/db_root_password.txt
```

Start the stack:

```bash
docker compose up -d
```

Once the containers are running, open http://localhost:3000 in your browser. Make sure port 3000 is free.

![Application screenshot](./output.jpg)

Stop and remove the containers:

```bash
docker compose down
```

## Deployment Pipeline

1. **Local development and testing** - build and run each component (frontend, backend, database) with Docker Compose.
2. **Containerization** - build Docker images and push them to Amazon ECR.
3. **Kubernetes configuration** - maintain manifests for Deployments, Services, and supporting resources.
4. **EKS cluster** - provision the VPC, IAM roles, security groups, and EKS cluster on AWS with Terraform (see [`terraform/`](terraform/)).
5. **ArgoCD** - install ArgoCD on the cluster and connect it to the manifests repository so changes sync automatically (GitOps).
6. **Monitoring** - deploy Prometheus for metrics collection and Grafana for dashboards.
7. **Quality and CI/CD** - run SonarQube for code quality and GitHub Actions for the automated pipeline.

## Related Repositories

- **Project portal (website)** - [repository](https://github.com/NX1X/cloud-native-eks-portal)

## Credits

Based on a React-Java-MySQL application by the course instructor, Lidor Gerstel, forked from [react-java0mysql](https://github.com/lidorg-dev/react-java0mysql). Completed as a team project.

## License

Released under the [Apache License 2.0](LICENSE).
