# Testing Guide

This document describes the tests performed to verify the infrastructure's availability, scalability, and security.

---

# Test 1 - Application Accessibility

## Objective

Verify that the application is accessible through the Application Load Balancer.

## Steps

1. Copy the ALB DNS name.
2. Open it in a web browser.
3. Verify that the webpage loads successfully.

**Expected Result**

The application should load without directly accessing any EC2 instance.

---

# Test 2 - Load Balancer

## Objective

Verify that traffic is distributed across multiple EC2 instances.

## Steps

1. Refresh the webpage several times.
2. Observe the Instance ID displayed on the webpage.

**Expected Result**

Different Instance IDs should appear, indicating that the ALB is routing traffic between healthy instances.

---

# Test 3 - Target Group Health Checks

## Objective

Verify that all EC2 instances are healthy.

## Steps

1. Navigate to EC2 → Target Groups.
2. Open the Target Group associated with the ALB.
3. Check the Targets tab.

**Expected Result**

All registered targets should display a Healthy status.

---

# Test 4 - Auto Scaling

## Objective

Verify that the Auto Scaling Group launches additional instances when required.

## Steps

1. Connect to one EC2 instance using Session Manager or SSH.
2. Install the stress utility.

```bash
sudo amazon-linux-extras install epel -y
sudo yum install stress -y
```

3. Generate CPU load.

```bash
stress --cpu 2 --timeout 300
```

4. Monitor the Auto Scaling Group.

**Expected Result**

When CPU utilization exceeds the configured threshold, the Auto Scaling Group launches a new EC2 instance.

---

# Test 5 - Instance Recovery

## Objective

Verify automatic replacement of failed instances.

## Steps

1. Terminate one EC2 instance from the console.
2. Monitor the Auto Scaling Group.

**Expected Result**

The unhealthy instance is removed and automatically replaced with a new EC2 instance.

---

# Test 6 - Private Subnet Verification

## Objective

Verify that backend servers are not publicly accessible.

## Steps

1. Open the EC2 Console.
2. Select an application instance.
3. Check the Public IPv4 Address field.

**Expected Result**

The EC2 instance should not have a public IP address.

---

# Test 7 - NAT Gateway

## Objective

Verify outbound internet access for private EC2 instances.

## Steps

SSH into an EC2 instance and run:

```bash
ping google.com

sudo yum update -y
```

**Expected Result**

Outbound internet connectivity should work successfully while inbound internet access remains blocked.

---

# Test Summary

| Test | Status |
|-------|--------|
| Application Accessibility | Passed |
| Load Balancer | Passed |
| Target Group Health Checks | Passed |
| Auto Scaling | Passed |
| Instance Recovery | Passed |
| Private Subnets | Passed |
| NAT Gateway Connectivity | Passed |
