# Deployment Guide

This document describes the step-by-step process used to deploy the production-ready web infrastructure manually through the AWS Management Console.

---

# Prerequisites

- AWS Account
- Basic knowledge of AWS networking
- AWS Management Console access

---

# Step 1 – Create a VPC

Create a new VPC with the following configuration:

| Setting | Value |
|---------|-------|
| Name | Production-VPC |
| IPv4 CIDR | 10.0.0.0/16 |

This VPC acts as the isolated network for the entire infrastructure.

---

# Step 2 – Create Subnets

Create four subnets distributed across two Availability Zones.

| Subnet | Type | Availability Zone |
|---------|------|-------------------|
| Public Subnet 1 | Public | AZ-1 |
| Private Subnet 1 | Private | AZ-1 |
| Public Subnet 2 | Public | AZ-2 |
| Private Subnet 2 | Private | AZ-2 |

The public subnets host the Application Load Balancer and NAT Gateways.

The private subnets host the EC2 instances.

---

# Step 3 – Attach an Internet Gateway

Create an Internet Gateway and attach it to the VPC.

This enables internet connectivity for public resources.

---

# Step 4 – Configure Route Tables

## Public Route Table

Associate both public subnets.

Add the following route:

| Destination | Target |
|-------------|--------|
| 0.0.0.0/0 | Internet Gateway |

---

## Private Route Tables

Associate each private subnet with its corresponding route table.

Configure the default route:

| Destination | Target |
|-------------|--------|
| 0.0.0.0/0 | NAT Gateway |

This allows private EC2 instances to access the internet without exposing them publicly.

---

# Step 5 – Create NAT Gateways

Deploy one NAT Gateway in each public subnet.

Allocate an Elastic IP address for each NAT Gateway.

Using one NAT Gateway per Availability Zone improves availability and avoids cross-AZ dependency.

---

# Step 6 – Configure Security Groups

## Application Load Balancer

Allow:

- HTTP (80) from Anywhere
- HTTPS (443) from Anywhere (optional)

---

## EC2 Instances

Allow:

- HTTP (80) from the ALB Security Group
- SSH (22) only from your IP (optional for administration)

The EC2 instances are not publicly accessible.

---

# Step 7 – Create a Launch Template

Configure the Launch Template with:

- Amazon Linux 2 AMI
- t2.micro Instance Type
- EC2 Security Group
- IAM Role (if required)
- User Data Script

The Launch Template is used by the Auto Scaling Group to launch identical instances.

---

# Step 8 – Create an Auto Scaling Group

Configure the Auto Scaling Group.

| Setting | Value |
|---------|-------|
| Minimum Capacity | 2 |
| Desired Capacity | 2 |
| Maximum Capacity | 4 |

Deploy instances only in the private subnets.

Attach the Auto Scaling Group to the Target Group.

---

# Step 9 – Create the Application Load Balancer

Configure the ALB as:

- Internet Facing
- HTTP Listener
- Public Subnets
- Target Group attached to the Auto Scaling Group

Enable Health Checks.

The ALB distributes incoming traffic evenly across healthy EC2 instances.

---

# Step 10 – Verify Deployment

After deployment:

- Access the ALB DNS name.
- Verify that the application loads successfully.
- Refresh the page several times to observe responses from different EC2 instances.
- Confirm that all targets are healthy in the Target Group.

---

# Deployment Summary

The completed infrastructure consists of:

- 1 Custom VPC
- 2 Public Subnets
- 2 Private Subnets
- 2 NAT Gateways
- 1 Internet Gateway
- 1 Application Load Balancer
- 1 Launch Template
- 1 Auto Scaling Group
- Multiple EC2 instances in private subnets

This architecture provides high availability, scalability, and secure network isolation by keeping application servers inside private subnets while exposing only the Application Load Balancer to the internet.
