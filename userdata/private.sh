#!/bin/bash
set -eux
apt-get update -y
apt-get install -y nginx curl unzip
systemctl enable nginx
systemctl start nginx
hostnamectl set-hostname private-app
echo "Hello from private EC2" > /var/www/html/index.nginx-debian.html
