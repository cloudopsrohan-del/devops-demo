#!/bin/bash
# Run this on a fresh EC2 instance

echo "Setting up EC2 instance for DevOps demo..."

# Update system
sudo apt update && sudo apt upgrade -y

# Install Node.js
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs

# Install PM2 for process management
sudo npm install -g pm2

# Install Git
sudo apt-get install -y git

# Create app directory
mkdir -p /home/ubuntu/devops-demo-app
cd /home/ubuntu/devops-demo-app

# Clone your repository (replace with your actual repo)
git clone https://github.com/your-username/devops-demo-app.git .

# Install app dependencies
npm install

# Make deploy script executable
chmod +x deploy.sh

# Start the application with PM2
NODE_ENV=production pm2 start app.js --name "devops-demo-app"
pm2 startup
pm2 save

echo "✅ EC2 instance setup complete!"
echo "📝 Don't forget to:"
echo "   1. Open port 3000 in EC2 security group"
echo "   2. Set up GitHub Secrets: EC2_HOST and EC2_SSH_KEY"