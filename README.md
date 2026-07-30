# AWS Production-Ready Web Infrastructure

A production-ready, highly available web infrastructure deployed on **Amazon Web Services (AWS)** using industry best practices. This project demonstrates how to build a secure, scalable, and fault-tolerant architecture by leveraging multiple AWS services such as **VPC, EC2, Auto Scaling Group, Application Load Balancer, NAT Gateway, and Security Groups**.

The application servers are deployed in **private subnets** across **two Availability Zones**, ensuring high availability while preventing direct public access. Incoming traffic is distributed through an **Application Load Balancer (ALB)**, and outbound internet connectivity is provided via **NAT Gateways**.

---

## Project Objectives

- Build a production-ready AWS infrastructure.
- Deploy application servers in private subnets.
- Achieve high availability across two Availability Zones.
- Automatically scale infrastructure based on workload.
- Secure backend instances from direct internet exposure.
- Follow AWS Well-Architected Framework principles.

---

## AWS Services Used

| Service | Purpose |
|----------|---------|
| Amazon VPC | Creates an isolated virtual network |
| EC2 | Hosts the web application |
| Application Load Balancer | Distributes incoming traffic |
| Auto Scaling Group | Automatically launches and replaces EC2 instances |
| Launch Template | Defines EC2 instance configuration |
| NAT Gateway | Provides outbound internet access for private instances |
| Internet Gateway | Allows public internet access to the ALB |
| Route Tables | Controls network traffic |
| Security Groups | Acts as virtual firewalls |
| CloudWatch | Monitors instance health and metrics |

---

## Architecture

![Architecture Diagram](architecture/architecture.png)

---

## Architecture Overview

The infrastructure is designed following AWS best practices for security, scalability, and fault tolerance.

- Users access the application through an internet-facing **Application Load Balancer (ALB)**.
- The ALB distributes incoming traffic across EC2 instances running in **two Availability Zones**.
- EC2 instances are deployed inside **private subnets** and do not have public IP addresses.
- Outbound internet access is provided through **NAT Gateways** located in the public subnets.
- Auto Scaling automatically launches new instances when demand increases and replaces unhealthy instances when required.
- Security Groups ensure that only necessary traffic reaches each component.

---

## High Availability

This architecture is designed to remain available even if one Availability Zone becomes unavailable.

- EC2 instances are deployed across two Availability Zones.
- The Application Load Balancer performs health checks and routes traffic only to healthy instances.
- Auto Scaling automatically replaces failed EC2 instances.
- Multiple NAT Gateways provide outbound connectivity for private instances.

---

## Security

The infrastructure follows security best practices by minimizing public exposure.

- EC2 instances are deployed in private subnets.
- Only the Application Load Balancer is publicly accessible.
- Security Groups restrict inbound and outbound traffic.
- Backend instances are accessible only through the Load Balancer.
- Internet access for private instances is available only through NAT Gateways.

---

## Repository Structure

```text
aws-production-ready-web-infrastructure/
│
├── README.md
├── architecture/
│   └── architecture.png
├── screenshots/
├── scripts/
│   └── userdata.sh
└── docs/
    ├── deployment-guide.md
    └── testing.md
```

---

## Deployment

This infrastructure was deployed manually using the **AWS Management Console**.

For a detailed deployment walkthrough, refer to:

- `docs/deployment-guide.md`

---

## Testing

Testing procedures and validation steps are available in:

- `docs/testing.md`

---

## Future Improvements

- Infrastructure as Code using Terraform
- HTTPS with AWS Certificate Manager
- Route 53 Domain Integration
- AWS WAF
- CI/CD Pipeline using GitHub Actions
- CloudFront CDN

---

## Author

**Ayush Shinde**
