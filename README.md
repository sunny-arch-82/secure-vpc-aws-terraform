# Secure VPC Setup with EC2 using Terraform

## Overview
This project builds a secure AWS VPC using Terraform with public and private subnets, a bastion host, and a private EC2 instance. It demonstrates networking, security, and routing concepts in AWS.

---

## Architecture
- VPC: 10.0.0.0/16
- 2 Public Subnets (for bastion + NAT)
- 2 Private Subnets (for application)
- Internet Gateway (public internet access)
- NAT Gateway (private subnet outbound access)
- Bastion Host (public EC2)
- Private EC2 (no public IP)
- Security Groups and NACLs
- IAM Role for EC2

---

## Requirements
- Terraform
- AWS CLI
- AWS account with permissions
- SSH key pair

---

## Setup

### 1. Configure AWS
aws configure

### 2. Generate SSH Key
ssh-keygen -t rsa -b 2048 -f ~/.ssh/secure-vpc-key
chmod 400 ~/.ssh/secure-vpc-key

### 3. Create variables file
cp terraform.tfvars.example terraform.tfvars

Edit terraform.tfvars:
public_key_path = "/home/your-user/.ssh/secure-vpc-key.pub"
my_ip = "YOUR_PUBLIC_IP/32"

Get your IP:
curl -4 ifconfig.me

---

## Run Terraform

terraform init
terraform validate
terraform plan
terraform apply

---

## Outputs

terraform output

Important values:
- bastion_public_ip
- private_instance_private_ip

---

## Access

### SSH to Bastion
ssh -i ~/.ssh/secure-vpc-key ubuntu@<bastion_public_ip>

### SSH to Private EC2 via Bastion
ssh -i ~/.ssh/secure-vpc-key -J ubuntu@<bastion_public_ip> ubuntu@<private_ip>

---

## How it works

- Public subnet → connected to Internet Gateway  
- Private subnet → uses NAT Gateway for outbound internet  
- Bastion host → entry point into private network  
- Private EC2 → no public access, only via bastion  
- Security Groups → control instance-level access  
- NACLs → control subnet-level traffic  

---

## Tests

On bastion:
curl -I https://google.com

On private EC2:
curl -I https://google.com
sudo apt update
curl localhost

Expected:
- Internet works on both
- Private EC2 accessible only via bastion
- Nginx runs on private instance

---

## Cleanup
terraform destroy

---

## Notes
- NAT Gateway costs money, destroy after use
- Do not commit:
  - terraform.tfvars
  - .tfstate files
  - private keys
