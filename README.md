# AWS Production Ready Web Infrastructure

A production-ready highly available web infrastructure deployed on AWS using best practices.

## Architecture

![Architecture](architecture/architecture.png)

## Features

- Custom VPC
- 2 Availability Zones
- Public & Private Subnets
- Application Load Balancer
- Auto Scaling Group
- EC2 Instances in Private Subnets
- NAT Gateway
- Internet Gateway
- Security Groups
- Launch Template
- High Availability
- Fault Tolerance

---

## Architecture Overview

The infrastructure is designed using AWS best practices.

- Users access the application through an Application Load Balancer.
- The ALB distributes traffic across EC2 instances running in two Availability Zones.
- EC2 instances are launched inside private subnets.
- Outbound internet access is provided through NAT Gateways.
- Auto Scaling automatically replaces unhealthy instances and scales based on CPU utilization.

---

## Folder Structure
