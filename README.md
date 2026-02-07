Terraform Strapi Private Ec2 Deployment


Terraform – Private EC2 Strapi Deployment on AWS

This project provisions a production-style AWS infrastructure using Terraform to deploy a Strapi application running in Docker on a private EC2 instance, accessible via an Application Load Balancer (ALB) in public subnets.

All environment-specific values are managed using tfvars.

Architecture Overview :

Custom VPC

Public & Private Subnets (Multi-AZ ready)

Internet Gateway (IGW)

NAT Gateway (for private subnet outbound access)

Application Load Balancer (Public)

Private EC2 Instance (Docker + Strapi)

Security Groups 

Key Pair for SSH access

Internet
   │
[ ALB - Public Subnets ]
   │
[ Private EC2 (Docker + Strapi) ]
   │
[ NAT Gateway ] → Internet (outbound only)

 Project Structure

terraform-private-ec2/
├── main.tf
├── provider.tf
├── variables.tf
├── outputs.tf
├── keypair.tf
├── modules
        ├── alb
              ├── main.tf
              ├── variables.tf
              ├── outputs.tf
        ├── vpc
              ├── main.tf
              ├── variables.tf
        ├── ec2
              ├── main.tf
              ├── variables.tf
              ├── outputs.tf
        ├── IAM
              ├── main.tf
              ├── outputs.tf
├── user_data.sh
├── terraform.tfvars
└── README.md

Security Design
Security Groups

ALB Security Group

Inbound: HTTP (80) from 0.0.0.0/0

Outbound: All


App: Strapi (Headless CMS)

Runtime: Docker

Access: Via ALB DNS

Strapi runs as a Docker container started via user_data.

user_data Responsibilities

The EC2 instance bootstraps itself using user_data:

Updates OS packages

Installs Docker

Starts & enables Docker service

Pulls Strapi Docker image

Runs Strapi


Deployment Steps

# Initialize Terraform
terraform init

# Review plan
terraform plan


# Apply infrastructure
terraform apply


Accessing Strapi App

After apply completes:

terraform output alb_dns_name

Open in browser:

http://<ALB-DNS-NAME>

Strapi admin UI will be available.
