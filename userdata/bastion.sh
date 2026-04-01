#!/bin/bash
set -eux
apt-get update -y
apt-get install -y curl unzip net-tools
hostnamectl set-hostname bastion-host
