# Terraform AWS High Availability Web Infrastructure

## Project Overview

This project provisions a highly available production-ready web infrastructure on AWS using Terraform.

The infrastructure includes:

- Default VPC
- Public Subnets
- Application Load Balancer (ALB)
- Target Group
- Launch Template
- Auto Scaling Group
- Amazon EC2
- Security Groups
- Outputs

The project follows Infrastructure as Code (IaC) best practices and demonstrates how to build a scalable and highly available web application infrastructure using Terraform.

---

# Architecture

```text
                     Internet
                         │
                 Internet Gateway
                         │
          Application Load Balancer
                   │            │
          Target Group (HTTP Health Checks)
                   │            │
            EC2 Instance    EC2 Instance
             (AZ A)           (AZ B)
                   ▲
                   │
         Auto Scaling Group
                   │
           Launch Template
```

---

# Project Screenshots

## Infrastructure Diagram

![Infrastructure Diagram](screenshots/infrastructure.png)

---

## Application Dashboard

![Application Dashboard](screenshots/dashboard.png)

---

# Technologies Used

- Terraform
- AWS EC2
- Application Load Balancer
- Auto Scaling Group
- Launch Template
- Target Group
- Security Groups
- Amazon Linux 2023
- Nginx

---

# Project Structure

```text
.
├── versions.tf
├── provider.tf
├── variables.tf
├── terraform.tfvars
├── data.tf
├── security.tf
├── launch-template.tf
├── alb.tf
├── autoscaling.tf
├── outputs.tf
├── userdata.sh
├── .gitignore
├── README.md
└── screenshots
    ├── infrastructure.png
    └── dashboard.png
```

---

# Features

✔ Infrastructure as Code (Terraform)

✔ Highly Available Architecture

✔ Application Load Balancer

✔ Auto Scaling Group

✔ Launch Template

✔ Health Checks

✔ Secure Security Groups

✔ Automated EC2 Provisioning

✔ Amazon Linux 2023

✔ Nginx Web Server

---

# Prerequisites

- Terraform installed
- AWS CLI configured
- AWS Account
- IAM User with sufficient permissions

---

# Deployment

## Initialize Terraform

```bash
terraform init
```

## Validate Configuration

```bash
terraform validate
```

## Format Files

```bash
terraform fmt
```

## Review Execution Plan

```bash
terraform plan
```

## Deploy Infrastructure

```bash
terraform apply
```

## Destroy Infrastructure

```bash
terraform destroy
```

---

# Learning Objectives

This project demonstrates knowledge of:

- Infrastructure as Code (IaC)
- AWS Compute Services
- Application Load Balancer
- Auto Scaling
- Launch Templates
- Security Groups
- High Availability
- Health Checks
- Production Infrastructure Design
- Terraform Best Practices

---

# Future Improvements

- HTTPS using ACM
- Route 53 Domain Integration
- AWS WAF
- CloudWatch Monitoring
- SNS Notifications
- S3 Remote Backend
- DynamoDB State Locking
- CI/CD Pipeline
- Docker Containers
- Amazon ECS

---

# Author

**Hassan Ibrahim**

Cloud Engineer

AWS Certified Cloud Practitioner

AWS Certified Solutions Architect – Associate

GitHub:
https://github.com/HassanIbrahim33

LinkedIn:
https://linkedin.com/in/hassan-ibrahim-000026395