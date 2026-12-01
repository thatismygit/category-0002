# AWS Multi-Website Infrastructure Automation

**Infrastructure as Code | AWS | Terraform | Terraform Cloud | DevOps**

## Overview

This repository contains a reusable, modular AWS infrastructure setup designed to host and manage multiple websites using Terraform.

The architecture separates shared infrastructure components from individual website configurations, allowing multiple websites to use common AWS resources while maintaining independent configurations.

The goal is to build a scalable, reusable, and maintainable infrastructure environment using Infrastructure as Code (IaC).

## Architecture

The infrastructure is organized into three major sections:

- **Platform:** Core AWS infrastructure and foundational resources.
- **Shared:** Reusable Terraform modules for common AWS services.
- **Websites:** Individual infrastructure configurations for each website.

## Repository Structure

```text
category-0002/
│
├── platform/
│   ├── main.tf
│   ├── providers.tf
│   ├── terraform.tf
│   ├── variables.tf
│   └── outputs.tf
│
├── shared/
│   ├── alb/
│   ├── cloudfront/
│   ├── laravel-app/
│   ├── networking/
│   ├── rds/
│   └── s3/
│
├── websites/
│   ├── 001-rushtv/
│   └── 002-woovimovie/
│
└── .gitignore
```

## AWS Services

The Terraform configurations are organized around the following AWS services:

| AWS Service | Purpose |
|---|---|
| Amazon VPC | Network isolation |
| Public/Private Subnets | Network segmentation |
| Internet Gateway | Internet connectivity |
| NAT Gateway | Outbound connectivity |
| Application Load Balancer | Traffic distribution |
| EC2 Auto Scaling | Application compute scaling |
| Amazon S3 | Object and application storage |
| Amazon RDS | Managed relational database |
| Amazon CloudFront | Content delivery |
| AWS IAM | Identity and access management |
| AWS Route 53 | DNS management |
| AWS ACM | SSL/TLS certificates |

## Infrastructure Modules

### 1. Platform

Contains the foundational infrastructure configuration.

### 2. Shared Modules

Reusable Terraform modules:

- `alb` – Application Load Balancer configuration.
- `cloudfront` – CDN and distribution configuration.
- `laravel-app` – Application compute and IAM configuration.
- `networking` – VPC, subnets, gateways and routing.
- `rds` – Relational database infrastructure.
- `s3` – Storage bucket configuration.

### 3. Websites

Each website has its own Terraform configuration.

Currently configured website directories:

- `001-rushtv`
- `002-woovimovie`

This structure makes it easier to onboard additional websites without duplicating all shared infrastructure code.

## Technology Stack

- **Cloud Provider:** Amazon Web Services (AWS)
- **Infrastructure as Code:** Terraform
- **Infrastructure Management:** Terraform Cloud
- **Version Control:** Git
- **Source Code Management:** GitHub
- **Operating Environment:** Linux
- **Application Infrastructure:** EC2, ALB, Auto Scaling, S3 and RDS

## Deployment Workflow

### Prerequisites

Install and configure:

- Terraform CLI
- Git
- AWS account
- Terraform Cloud account
- GitHub repository access

### Step 1: Clone Repository

```bash
git clone git@github.com:thatismygit/category-0002.git

cd category-0002
```

### Step 2: Initialize Platform

```bash
cd platform

terraform init
terraform validate
terraform plan
```

### Step 3: Initialize Website Infrastructure

For RushTV:

```bash
cd ../websites/001-rushtv

terraform init
terraform validate
terraform plan
```

For WooViMovie:

```bash
cd ../002-woovimovie

terraform init
terraform validate
terraform plan
```

Review the Terraform plan before applying any infrastructure changes.

**Note:** Apply the platform infrastructure before website configurations when the website configurations depend on platform resources. Verify the module outputs and dependencies before deployment.

## Terraform Cloud Integration

This project can be managed using Terraform Cloud workspaces connected to the GitHub repository.

Recommended working directories:

| Workspace | Working Directory |
|---|---|
| Platform | `platform` |
| RushTV | `websites/001-rushtv` |
| WooViMovie | `websites/002-woovimovie` |

Configure the appropriate AWS credentials and Terraform input variables in each workspace.

Use workspace variables for sensitive information rather than committing credentials or secret values to GitHub.

## Version Control

The repository uses Git for version control.

Typical workflow:

```bash
git status

git add .

git commit -m "Update infrastructure configuration"

git push origin main
```

The `.gitignore` file excludes Terraform-generated files, state files, environment files and sensitive configuration files.

Terraform lock files (`.terraform.lock.hcl`) are committed to maintain consistent provider selections.

## Security Considerations

- Never commit AWS access keys or secret keys.
- Do not commit Terraform state files.
- Keep sensitive `.tfvars` files outside version control.
- Store sensitive workspace variables securely.
- Follow the principle of least privilege for IAM permissions.
- Restrict database access to authorized network sources.
- Use HTTPS certificates for website traffic.

## Project Objectives

- Implement reusable Terraform modules.
- Automate AWS infrastructure provisioning.
- Host multiple websites using shared infrastructure.
- Improve infrastructure scalability and maintainability.
- Manage infrastructure through Terraform Cloud.
- Maintain version-controlled infrastructure configurations.

## Future Improvements

- Implement CI/CD pipelines using GitHub Actions.
- Add automated Terraform formatting and validation.
- Implement infrastructure security scanning.
- Improve monitoring and logging.
- Add automated backup and disaster recovery strategies.
- Introduce automated deployment workflows.

## Author

**Vishnu Pandey**

DevOps | AWS | Terraform | Infrastructure Automation

GitHub: [@thatismygit](https://github.com/thatismygit)

---

*This project demonstrates modular Infrastructure as Code practices for managing multiple website environments on AWS.*
