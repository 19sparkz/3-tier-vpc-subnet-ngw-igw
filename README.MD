# 3-Tier VPC with Public, Private, and Database Subnets

## Project Overview
This Terraform project provisions a **3-tier VPC architecture on AWS** following best practices for **network segmentation, security, and high availability**. The architecture includes:

- **Public Subnets:** Hosts resources requiring internet access (e.g., NAT Gateways, Bastion hosts).  
- **Private Subnets:** Hosts application servers that require outbound internet access but are not directly accessible from the internet.  
- **Database Subnets:** Isolated layer for database instances with no direct internet access.  

Traffic flow is managed using:
- **Internet Gateway (IGW):** Attached to public subnets for inbound/outbound internet traffic.  
- **NAT Gateway (NGW):** Allows private subnet resources to access the internet securely.  
- **Route Tables:** Custom route tables ensure proper routing for public, private, and database subnets.  

![VPC Architecture](vpc/infra.png)

---

## Repository Structure

├── backend.tf
├── main.tf
├── provider.tf
├── README.md
├── terraform.tfvars
├── variable.tf
└── vpc/
├── backend.tf
├── nat-gateway.tf
├── route-table.tf
├── subnet.tf
├── terraform.tfstate
├── terraform.tfstate.backup
├── terraform.tfvars
├── variable.tf
└── vpc.tf
---

## Prerequisites
- Terraform >= 1.5.0  
- AWS CLI configured with proper credentials  
- AWS account with permissions to create VPC, subnets, NAT Gateways, and related resources  

---
