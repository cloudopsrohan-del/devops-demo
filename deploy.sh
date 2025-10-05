#!/bin/bash
echo "🚀 Starting deployment..."

# Navigate to app directory
cd /home/ubuntu/devops-demo-app

# Pull the latest changes
echo "📥 Pulling latest code..."
git pull origin main

# Install dependencies
echo "📦 Installing dependencies..."
npm install

# Set environment variables
export NODE_ENV=production
export APP_MESSAGE="Hello from AWS EC2! Automated Deployment Works!"
export APP_VERSION="1.1.0"

# Restart the application
echo "🔄 Restarting application..."
# Find and kill the existing process
pm2 stop devops-demo-app || true
pm2 start app.js --name "devops-demo-app"

echo "✅ Deployment completed successfully!"
echo "🌐 Application should be running on: http://$(curl -s http://169.254.169.254/latest/meta-data/public-ipv4):3000"