#!/bin/bash
set -e

echo "Starting EC2 instance setup..."

# Update system packages
apt-get update
apt-get upgrade -y

# Install Nginx web server
apt-get install -y nginx

# Create the HTML content
cat > /var/www/html/index.html << 'HTMLEOF'
${html_content}
HTMLEOF

# Start and enable Nginx
systemctl start nginx
systemctl enable nginx

echo "EC2 instance setup completed successfully!"
