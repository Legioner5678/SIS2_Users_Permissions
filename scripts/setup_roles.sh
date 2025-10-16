#!/bin/bash
# Setup roles and users for SIS2 project

# Create groups
sudo groupadd admin
sudo groupadd auditor
sudo groupadd automation
sudo groupadd developer

# Create users
sudo useradd -m -s /bin/bash -g admin admin_user
sudo useradd -m -s /bin/bash -g auditor audit_user
sudo useradd -m -s /bin/bash -g automation bot_user
sudo useradd -m -s /bin/bash -g developer dev_user

# Create project directory and set permissions
sudo mkdir -p /home/projects
sudo chown dev_user:developer /home/projects
sudo chmod 770 /home/projects

# Add sudo permissions
echo "admin_user ALL=(ALL:ALL) ALL" | sudo tee -a /etc/sudoers
echo "bot_user ALL=(ALL) NOPASSWD: /usr/bin/systemctl restart nginx" | sudo tee -a /etc/sudoers
