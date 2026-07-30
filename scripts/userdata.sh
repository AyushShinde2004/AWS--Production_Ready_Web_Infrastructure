#!/bin/bash

# Update packages
yum update -y

# Install Apache Web Server
yum install -y httpd

# Enable and Start Apache
systemctl enable httpd
systemctl start httpd

# Retrieve EC2 Metadata
TOKEN=$(curl -X PUT "http://169.254.169.254/latest/api/token" \
-H "X-aws-ec2-metadata-token-ttl-seconds: 21600")

INSTANCE_ID=$(curl -H "X-aws-ec2-metadata-token:$TOKEN" \
-s http://169.254.169.254/latest/meta-data/instance-id)

AZ=$(curl -H "X-aws-ec2-metadata-token:$TOKEN" \
-s http://169.254.169.254/latest/meta-data/placement/availability-zone)

PRIVATE_IP=$(curl -H "X-aws-ec2-metadata-token:$TOKEN" \
-s http://169.254.169.254/latest/meta-data/local-ipv4)

HOSTNAME=$(hostname)

DATE=$(date)

cat <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html>

<head>

<title>AWS Production Infrastructure</title>

<style>

body{
    margin:0;
    background:#232F3E;
    color:white;
    font-family:Arial,Helvetica,sans-serif;
}

.container{
    width:700px;
    margin:70px auto;
    text-align:center;
    background:#37475A;
    border-radius:12px;
    padding:40px;
    box-shadow:0 0 20px rgba(0,0,0,.3);
}

h1{
    color:#FF9900;
}

table{
    width:100%;
    border-collapse:collapse;
    margin-top:30px;
}

td{
    padding:12px;
    border-bottom:1px solid #4f647d;
}

.footer{
    margin-top:30px;
    color:#d3d3d3;
}

</style>

</head>

<body>

<div class="container">

<h1>AWS Production Ready Infrastructure</h1>

<h2>High Availability Demo</h2>

<table>

<tr>
<td><strong>Instance ID</strong></td>
<td>$INSTANCE_ID</td>
</tr>

<tr>
<td><strong>Hostname</strong></td>
<td>$HOSTNAME</td>
</tr>

<tr>
<td><strong>Availability Zone</strong></td>
<td>$AZ</td>
</tr>

<tr>
<td><strong>Private IP</strong></td>
<td>$PRIVATE_IP</td>
</tr>

<tr>
<td><strong>Request Served At</strong></td>
<td>$DATE</td>
</tr>

</table>

<div class="footer">

<p>Application served through AWS Application Load Balancer</p>

<p>Private EC2 • Auto Scaling • High Availability</p>

</div>

</div>

</body>

</html>

EOF

# Restart Apache
systemctl restart httpd
